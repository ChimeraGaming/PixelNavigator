.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;
.super Ljava/lang/Object;
.source "DragonWarriorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;

.field volatile pending:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Update;

.field final posted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

.field titleArt:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;

.field final titles:[Landroid/graphics/Bitmap;

.field final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 171
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->titles:[Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method close()V
    .locals 4

    .line 172
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->client:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "close"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->client:Ljava/lang/Object;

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
