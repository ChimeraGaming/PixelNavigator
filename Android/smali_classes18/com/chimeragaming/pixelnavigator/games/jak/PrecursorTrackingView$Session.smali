.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field actorScene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

.field actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

.field bitmap:Landroid/graphics/Bitmap;

.field blueVentStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field brokenCrates:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field inactiveEco:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field last:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

.field memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

.field nextActors:J

.field nextBlueVentRead:J

.field nextCrateRead:J

.field nextEco:J

.field nextRewards:J

.field rewardPositions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

.field state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 2153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2154
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 2161
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;

    .line 2162
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->brokenCrates:Ljava/util/Set;

    .line 2163
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->inactiveEco:Ljava/util/Set;

    .line 2164
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->blueVentStates:Ljava/util/Map;

    .line 2165
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;)V
    .locals 0

    .line 2153
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;-><init>()V

    return-void
.end method
