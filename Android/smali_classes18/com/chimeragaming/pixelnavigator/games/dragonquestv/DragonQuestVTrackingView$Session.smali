.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;
.super Ljava/lang/Object;
.source "DragonQuestVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field actors:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;

.field atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

.field camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

.field memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;

.field pickups:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;

.field final posted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

.field sceneAddress:I

.field volatile status:Ljava/lang/String;

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 121
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->status:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->close()V

    :cond_0
    return-void
.end method
