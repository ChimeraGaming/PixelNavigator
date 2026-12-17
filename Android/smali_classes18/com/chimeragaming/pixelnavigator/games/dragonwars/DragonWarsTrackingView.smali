.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;
.super Landroid/view/View;
.source "DragonWarsTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

.field ageNanos:J

.field analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

.field atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

.field cells:[B

.field current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

.field detected:Z

.field final frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

.field frames:J

.field final gestures:Landroid/view/GestureDetector;

.field legendFits:Z

.field final mapArea:Landroid/graphics/RectF;

.field markerDialog:Landroid/app/AlertDialog;

.field message:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field portraits:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field readNanos:J

.field selected:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

.field final waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field wideZoom:F

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 7
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 6
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->portraits:Ljava/util/Map;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->wideZoom:F

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->legendFits:Z

    const-string v0, "Waiting for Dragon Wars"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->message:Ljava/lang/String;

    .line 7
    const v0, -0xfdf8ef

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->setBackgroundColor(I)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const/high16 v1, -0x1000000

    const/4 v2, -0x1

    const-string v3, "shared/dragon_wars_nes/waiting.png"

    invoke-direct {v0, p1, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->gestures:Landroid/view/GestureDetector;

    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 26
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static signature(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)J
    .locals 7

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    mul-int/lit8 v0, v0, 0x29

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    add-int/2addr v0, v1

    int-to-long v0, v0

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    const-wide/16 v3, 0x1f

    if-eqz v2, :cond_0

    const/16 v2, 0x50

    :goto_0
    const/16 v5, 0xd0

    if-ge v2, v5, :cond_3

    mul-long/2addr v0, v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->sram:[B

    aget-byte v5, v5, v2

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    add-long/2addr v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v2, 0x9a0

    :goto_1
    const/16 v5, 0xb14

    if-ge v2, v5, :cond_2

    const/16 v5, 0xa28

    if-lt v2, v5, :cond_1

    const/16 v5, 0xa38

    if-ge v2, v5, :cond_1

    goto :goto_2

    :cond_1
    mul-long/2addr v0, v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->sram:[B

    aget-byte v5, v5, v2

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    add-long/2addr v0, v5

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/16 v2, 0x100

    :goto_3
    const/16 v5, 0x3a0

    if-ge v2, v5, :cond_3

    mul-long/2addr v0, v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->sram:[B

    aget-byte v5, v5, v2

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    add-long/2addr v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    return-wide v0
.end method


# virtual methods
.method analyze(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V
    .locals 11

    .line 11
    :goto_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v2, p1, :cond_4

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-nez v6, :cond_0

    goto :goto_3

    :cond_0
    const/4 v2, 0x0

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-boolean v3, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->analyze(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    move-result-object v2

    :goto_1
    move-object v8, v2

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iget-boolean v2, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eqz v2, :cond_3

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    array-length v3, v2

    move v4, v1

    :goto_2
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->model:I

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->paletteId:I

    invoke-virtual {p2, v9, v10, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->art(III)Landroid/graphics/Bitmap;

    move-result-object v9

    if-eqz v9, :cond_2

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->slot:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda0;

    move-object v3, v2

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_4
    :goto_3
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v2, p1, :cond_5

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v2, :cond_5

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    :goto_4
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_5

    :catchall_0
    move-exception v2

    goto :goto_6

    :catch_0
    move-exception v2

    :try_start_1
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v2, p1, :cond_5

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v2, :cond_5

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    goto :goto_4

    :cond_5
    :goto_5
    return-void

    :goto_6
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v3, p1, :cond_6

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v3, :cond_6

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_6
    throw v2
.end method

.method apply(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)V
    .locals 2

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    if-eq v0, v1, :cond_3

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panX:F

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v1, 0x12

    if-gt v0, v1, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->wideZoom:F

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->dismissPanels()V

    :cond_3
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->dismissPanels()V

    :cond_4
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->cells(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->cells:[B

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    return-void
.end method

.method area()V
    .locals 9

    .line 15
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->d()F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x42280000    # 42.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v3, 0x433e0000    # 190.0f

    mul-float/2addr v3, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v1, v5

    sub-float/2addr v4, v6

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v4, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, v0

    add-float/2addr v4, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x42a40000    # 82.0f

    mul-float/2addr v2, v0

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr v7, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-nez v2, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    int-to-float v2, v2

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    int-to-float v8, v8

    div-float/2addr v2, v8

    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v6

    sub-float/2addr v8, v3

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v0, v3

    sub-float/2addr v8, v0

    sub-float/2addr v7, v4

    mul-float/2addr v7, v2

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float v2, v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v1, v5

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    sub-float v1, v3, v0

    :goto_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    add-float/2addr v0, v1

    add-float/2addr v2, v4

    invoke-virtual {v3, v1, v4, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method battle(Landroid/graphics/Canvas;)V
    .locals 35

    .line 24
    move-object/from16 v9, p0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->d()F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42280000    # 42.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v1, v10, v11

    sub-float v12, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    div-float v1, v12, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v13

    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float v0, v13, v14

    add-float v8, v10, v0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->areaNames:[Ljava/lang/String;

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget-object v2, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v11

    const v0, 0x3f866666    # 1.05f

    mul-float v5, v13, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v8

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    array-length v15, v0

    const/4 v0, 0x4

    const/4 v7, 0x1

    const/4 v6, 0x2

    if-gt v15, v6, :cond_0

    invoke-static {v7, v15}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v5, v1

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v1

    int-to-double v1, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getHeight()I

    move-result v3

    int-to-double v3, v3

    const-wide v16, 0x3ff6666666666666L    # 1.4

    mul-double v3, v3, v16

    cmpl-double v1, v1, v3

    if-lez v1, :cond_1

    move v5, v0

    goto :goto_0

    :cond_1
    move v5, v6

    :goto_0
    add-int v1, v15, v5

    sub-int/2addr v1, v7

    div-int/2addr v1, v5

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    array-length v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    array-length v0, v0

    add-int/2addr v0, v4

    sub-int/2addr v0, v7

    div-int/2addr v0, v4

    add-float v16, v8, v13

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v10

    int-to-float v0, v0

    const v17, 0x40333333    # 2.8f

    mul-float v0, v0, v17

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v0, v3

    mul-float/2addr v0, v13

    sub-float v18, v2, v0

    int-to-float v0, v5

    div-float v19, v12, v0

    sub-float v0, v18, v16

    int-to-float v1, v1

    div-float v20, v0, v1

    const/4 v8, 0x0

    move v3, v8

    :goto_1
    const v21, 0x3f3851ec    # 0.72f

    const/high16 v22, 0x3f400000    # 0.75f

    const-string v2, " / "

    if-ge v3, v15, :cond_3

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    aget-object v1, v0, v3

    rem-int v0, v3, v5

    int-to-float v0, v0

    mul-float v0, v0, v19

    add-float v23, v10, v0

    div-int v0, v3, v5

    int-to-float v0, v0

    mul-float v0, v0, v20

    add-float v24, v16, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->enemyNames:[Ljava/lang/String;

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->nameId:I

    aget-object v6, v6, v7

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " x"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->count:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    div-float v0, v19, v11

    add-float v26, v23, v0

    add-float v7, v24, v13

    sub-float v27, v19, v13

    const v0, 0x3f733333    # 0.95f

    mul-float v28, v13, v0

    const/16 v29, -0x1

    sget-object v30, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object v14, v1

    move-object/from16 v1, p1

    move-object/from16 v31, v2

    move-object v2, v6

    move/from16 v32, v3

    move/from16 v3, v26

    move v6, v4

    move v4, v7

    move/from16 v33, v5

    move/from16 v5, v27

    move v7, v6

    move/from16 v6, v28

    move/from16 v34, v7

    const/16 v25, 0x1

    move/from16 v7, v29

    move-object/from16 v8, v30

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->portraits:Ljava/util/Map;

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->slot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    mul-float v1, v13, v11

    sub-float v1, v19, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v13

    sub-float v2, v20, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v2, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v1, v4

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v13

    add-float v4, v24, v4

    sub-float/2addr v2, v1

    div-float/2addr v2, v11

    add-float/2addr v4, v2

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v2, Landroid/graphics/RectF;

    sub-float v5, v19, v3

    div-float/2addr v5, v11

    add-float v5, v23, v5

    add-float v3, v19, v3

    div-float/2addr v3, v11

    add-float v3, v23, v3

    add-float/2addr v1, v4

    invoke-direct {v2, v5, v4, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v7, p1

    invoke-virtual {v7, v0, v3, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    move-object/from16 v7, p1

    const/4 v8, 0x0

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Avg HP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->memberHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v6, v31

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->maxMemberHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-float v24, v24, v20

    const v0, 0x40266666    # 2.6f

    mul-float/2addr v0, v13

    sub-float v4, v24, v0

    mul-float v5, v13, v22

    const v6, -0x1c1201

    sget-object v22, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v26

    move-object/from16 v7, v22

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Group HP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x3fb9999a    # 1.45f

    mul-float/2addr v0, v13

    sub-float v4, v24, v0

    mul-float v21, v21, v13

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, v21

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Distance "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->distance:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v13

    sub-float v4, v24, v0

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-int/lit8 v3, v32, 0x1

    move/from16 v7, v25

    move/from16 v5, v33

    move/from16 v4, v34

    const/4 v6, 0x2

    const/high16 v14, 0x3fc00000    # 1.5f

    goto/16 :goto_1

    :cond_3
    move-object v6, v2

    move/from16 v34, v4

    if-nez v15, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v11

    add-float v16, v16, v18

    div-float v4, v16, v11

    const v7, -0x514334

    sget-object v14, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "Resolving encounter"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v5, v13

    move-object v15, v6

    move v6, v7

    move-object v7, v14

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    goto :goto_3

    :cond_4
    move-object v15, v6

    :goto_3
    move/from16 v14, v34

    int-to-float v0, v14

    div-float/2addr v12, v0

    :goto_4
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    array-length v0, v0

    if-ge v8, v0, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    aget-object v7, v0, v8

    rem-int v0, v8, v14

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    mul-float/2addr v0, v12

    add-float v16, v10, v0

    div-int v0, v8, v14

    int-to-float v0, v0

    mul-float v0, v0, v17

    const/high16 v19, 0x3fc00000    # 1.5f

    add-float v0, v0, v19

    mul-float/2addr v0, v13

    add-float v20, v18, v0

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->name:Ljava/lang/String;

    sub-float v5, v12, v13

    mul-float v6, v13, v22

    const v23, -0x514334

    sget-object v24, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v16

    move/from16 v4, v20

    move-object v11, v7

    move/from16 v7, v23

    move/from16 v23, v8

    move-object/from16 v8, v24

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-float v4, v20, v13

    mul-float v5, v13, v21

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->kind:I

    const/4 v8, 0x2

    if-eq v0, v8, :cond_6

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->kind:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->mp:I

    if-lez v0, :cond_5

    goto :goto_5

    :cond_5
    const/high16 v11, 0x40000000    # 2.0f

    goto :goto_6

    :cond_6
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->mp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v11, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;->maxMp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v0, v13, v11

    add-float v4, v20, v0

    const v0, 0x3f266666    # 0.65f

    mul-float v5, v13, v0

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v16

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    :goto_6
    add-int/lit8 v0, v23, 0x1

    move v8, v0

    goto/16 :goto_4

    :cond_7
    return-void
.end method

.method contains(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;)Z
    .locals 5

    .line 12
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->source:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->source:I

    if-ne v3, v4, :cond_1

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->code:Ljava/lang/String;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->code:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->detail:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->detail:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method d()F
    .locals 1

    .line 14
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method public dismissPanels()V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    return-void
.end method

.method fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V
    .locals 9

    .line 18
    move-object v8, p0

    move v0, p6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object v2, p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v3, v1, p5

    if-lez v3, :cond_0

    div-float v1, p5, v1

    mul-float/2addr v0, v1

    :cond_0
    move v5, v0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move/from16 v6, p7

    move-object/from16 v7, p8

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    return-void
.end method

.method geometry()[F
    .locals 5

    .line 16
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->area()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    div-float/2addr v4, v3

    sub-float/2addr v2, v4

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->zoom:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->y:I

    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, v0

    sub-float/2addr v2, v4

    :cond_0
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panX:F

    add-float/2addr v1, v3

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->panY:F

    add-float/2addr v2, v3

    const/4 v3, 0x3

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    const/4 v0, 0x1

    aput v1, v3, v0

    const/4 v0, 0x2

    aput v2, v3, v0

    return-object v3
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->ageNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frames:J

    return-wide v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->detected:Z

    return v0
.end method

.method hold(FF)V
    .locals 7

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->area:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->geometry()[F

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    aget v1, v0, v1

    sub-float/2addr p1, v1

    const/4 v1, 0x0

    aget v2, v0, v1

    div-float/2addr p1, v2

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int p1, v2

    const/4 v2, 0x2

    aget v2, v0, v2

    sub-float/2addr p2, v2

    aget v0, v0, v1

    div-float/2addr p2, v0

    float-to-double v2, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int p2, v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->x:I

    if-ne v6, p1, :cond_2

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->y:I

    if-ne v6, p2, :cond_2

    if-nez v4, :cond_3

    move-object v4, v5

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_4

    const-string v6, "\n\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->detail:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    if-nez v4, :cond_6

    return-void

    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->dismissPanels()V

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p2, v4, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->richText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    invoke-virtual {p1, p2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->performHapticFeedback(I)Z

    :cond_7
    :goto_1
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 27
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->message:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, "Dragon Wars"

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method public isMapLegendFitting()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->legendFits:Z

    return v0
.end method

.method synthetic lambda$analyze$6$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;)V
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v0, p1, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    iget-boolean v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eq p1, v0, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eqz p1, :cond_1

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->portraits:Ljava/util/Map;

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_2

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->contains(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->dismissPanels()V

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$analyze$7$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map connected. Event details are unavailable."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$analyze$8$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V
    .locals 0

    .line 11
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analyze(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V
    .locals 0

    .line 8
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Ljava/lang/Exception;)V
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v0, p1, :cond_1

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Select "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "Download the Dragon Wars maps, then reopen the companion."

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    :cond_1
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$3$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V
    .locals 9

    .line 8
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;-><init>(Landroid/content/Context;)V

    const-string v1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->post(Ljava/lang/Runnable;)Z

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->close()V

    :goto_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V
    .locals 4

    .line 9
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->read:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->readNanos:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->ageNanos:J

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-dragonwars-DragonWarsTrackingView(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V
    .locals 0

    .line 9
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analyze(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    return-void
.end method

.method legend(Landroid/graphics/Canvas;)V
    .locals 28

    .line 19
    move-object/from16 v9, p0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->d()F

    move-result v10

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float v11, v10, v0

    const/high16 v0, 0x42280000    # 42.0f

    invoke-static {v0, v11}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v13, v10, v0

    add-float v8, v12, v13

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v12

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v10

    sub-float v14, v0, v1

    const/4 v0, 0x1

    iput-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->legendFits:Z

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v5, v10, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "MAP"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move v4, v8

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr v0, v10

    add-float v15, v8, v0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->areaNames:[Ljava/lang/String;

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget-object v2, v0, v1

    const/high16 v0, 0x41400000    # 12.0f

    mul-float v8, v10, v0

    const v7, -0x514334

    sget-object v16, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v15

    move v5, v14

    move v6, v8

    move/from16 v17, v13

    move v13, v8

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v0, v10

    add-float/2addr v15, v0

    const-string v26, "?  Interaction"

    const-string v27, "Current position"

    const-string v18, "Door / passage"

    const-string v19, "Blocked passage"

    const-string v20, "U  Stairs up"

    const-string v21, "D  Stairs down"

    const-string v22, "S  Stairs / ladder"

    const-string v23, "T  Area transition"

    const-string v24, "I  Items"

    const-string v25, "!  Encounter"

    filled-new-array/range {v18 .. v27}, [Ljava/lang/String;

    move-result-object v16

    const/4 v8, 0x0

    move v7, v8

    :goto_0
    const/16 v0, 0xa

    if-ge v7, v0, :cond_7

    aget-object v2, v16, v7

    const-string v0, "Blocked"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, -0x3db9

    :goto_1
    move/from16 v18, v0

    goto :goto_4

    :cond_0
    const-string v0, "!"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, -0x5b95

    goto :goto_1

    :cond_1
    const-string v0, "Door"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "I "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    const-string v0, "U "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "D "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "S "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "T "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const v0, -0x516701

    goto :goto_1

    :cond_4
    :goto_2
    const v0, -0x7f1f4e

    goto :goto_1

    :cond_5
    :goto_3
    const v0, -0xb32601

    goto :goto_1

    :goto_4
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v1, v14

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6

    iput-boolean v8, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->legendFits:Z

    :cond_6
    sget-object v19, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move v4, v15

    move v5, v14

    move v6, v13

    move/from16 v20, v7

    move/from16 v7, v18

    move/from16 v18, v8

    move-object/from16 v8, v19

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    add-float/2addr v15, v11

    add-int/lit8 v7, v20, 0x1

    move/from16 v8, v18

    goto/16 :goto_0

    :cond_7
    add-float v4, v15, v17

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, v10, v0

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "Hold a marker"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 8
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 27
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 27
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->dismissPanels()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    .line 20
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    if-eqz v0, :cond_1b

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    if-nez v0, :cond_0

    goto/16 :goto_16

    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getHeight()I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v6, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->setBounds(IIII)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    const-wide/16 v10, 0x1

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->battle(Landroid/graphics/Canvas;)V

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frames:J

    add-long/2addr v0, v10

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frames:J

    return-void

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->area()V

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->legend(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->geometry()[F

    move-result-object v0

    aget v12, v0, v6

    const/4 v13, 0x1

    aget v14, v0, v13

    const/4 v15, 0x2

    aget v16, v0, v15

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const v7, -0xe7d7c8

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    int-to-float v0, v0

    mul-float/2addr v0, v12

    add-float v3, v14, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    int-to-float v0, v0

    mul-float/2addr v0, v12

    add-float v4, v16, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v14

    move/from16 v2, v16

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v5, v6

    :goto_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    const/4 v4, 0x3

    const/high16 v2, 0x3f800000    # 1.0f

    const/16 v23, 0x0

    if-ge v5, v0, :cond_15

    move v1, v6

    :goto_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    if-ge v1, v0, :cond_14

    move v0, v6

    :goto_2
    const/4 v6, 0x4

    if-ge v0, v6, :cond_13

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->cells:[B

    move-object/from16 v17, v3

    move/from16 v18, v10

    move-object/from16 v19, v11

    move/from16 v20, v1

    move/from16 v21, v5

    move/from16 v22, v0

    invoke-virtual/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;->boundary(I[BIII)I

    move-result v10

    if-nez v10, :cond_2

    move/from16 v21, v0

    move/from16 v22, v1

    move v10, v2

    move/from16 v24, v5

    goto/16 :goto_12

    :cond_2
    int-to-float v3, v1

    mul-float/2addr v3, v12

    add-float/2addr v3, v14

    int-to-float v11, v5

    mul-float/2addr v11, v12

    add-float v11, v16, v11

    if-ne v0, v13, :cond_3

    add-float v17, v3, v12

    goto :goto_3

    :cond_3
    move/from16 v17, v3

    :goto_3
    if-ne v0, v15, :cond_4

    add-float v18, v11, v12

    goto :goto_4

    :cond_4
    move/from16 v18, v11

    :goto_4
    if-ne v0, v4, :cond_5

    goto :goto_5

    :cond_5
    add-float/2addr v3, v12

    :goto_5
    move/from16 v19, v3

    if-nez v0, :cond_6

    goto :goto_6

    :cond_6
    add-float/2addr v11, v12

    :goto_6
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x413830

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const v4, 0x3d03126f    # 0.032f

    mul-float/2addr v4, v12

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move/from16 v21, v0

    move-object/from16 v0, p1

    move/from16 v22, v1

    move/from16 v1, v17

    move v3, v2

    move/from16 v2, v18

    const/high16 v15, 0x40400000    # 3.0f

    move/from16 v3, v19

    move-object/from16 v20, v4

    move v4, v11

    move/from16 v24, v5

    move-object/from16 v5, v20

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-ne v10, v13, :cond_7

    const/high16 v10, 0x3f800000    # 1.0f

    goto/16 :goto_12

    :cond_7
    add-float v17, v17, v19

    const/high16 v0, 0x40000000    # 2.0f

    div-float v17, v17, v0

    add-float v18, v18, v11

    div-float v18, v18, v0

    const v0, 0x3e3851ec    # 0.18f

    mul-float v11, v12, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3de147ae    # 0.11f

    mul-float/2addr v1, v12

    invoke-static {v15, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    rem-int/lit8 v5, v21, 0x2

    if-nez v5, :cond_8

    move v0, v11

    goto :goto_7

    :cond_8
    move/from16 v0, v23

    :goto_7
    sub-float v1, v17, v0

    if-ne v5, v13, :cond_9

    move v0, v11

    goto :goto_8

    :cond_9
    move/from16 v0, v23

    :goto_8
    sub-float v2, v18, v0

    if-nez v5, :cond_a

    move v0, v11

    goto :goto_9

    :cond_a
    move/from16 v0, v23

    :goto_9
    add-float v3, v17, v0

    if-ne v5, v13, :cond_b

    move v0, v11

    goto :goto_a

    :cond_b
    move/from16 v0, v23

    :goto_a
    add-float v4, v18, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v19, v0

    move-object/from16 v0, p1

    move v15, v5

    move-object/from16 v5, v19

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    if-eq v10, v6, :cond_d

    const/4 v1, 0x6

    if-ne v10, v1, :cond_c

    goto :goto_b

    :cond_c
    const v1, -0xb32601

    goto :goto_c

    :cond_d
    :goto_b
    const/16 v1, -0x3db9

    :goto_c
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v12

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-nez v15, :cond_e

    move v0, v11

    goto :goto_d

    :cond_e
    move/from16 v0, v23

    :goto_d
    sub-float v1, v17, v0

    if-ne v15, v13, :cond_f

    move v0, v11

    goto :goto_e

    :cond_f
    move/from16 v0, v23

    :goto_e
    sub-float v2, v18, v0

    if-nez v15, :cond_10

    move v0, v11

    goto :goto_f

    :cond_10
    move/from16 v0, v23

    :goto_f
    add-float v3, v17, v0

    if-ne v15, v13, :cond_11

    move v0, v11

    goto :goto_10

    :cond_11
    move/from16 v0, v23

    :goto_10
    add-float v4, v18, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3db851ec    # 0.09f

    if-nez v15, :cond_12

    sub-float v3, v17, v11

    mul-float/2addr v0, v12

    sub-float v6, v18, v0

    add-float v15, v18, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v3

    move v2, v6

    move v4, v15

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v17, v11

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move v1, v3

    goto :goto_11

    :cond_12
    mul-float/2addr v0, v12

    sub-float v6, v17, v0

    sub-float v4, v18, v11

    add-float v15, v17, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v6

    move v2, v4

    move v3, v15

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, v18, v11

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move v2, v4

    :goto_11
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_12
    add-int/lit8 v0, v21, 0x1

    move v2, v10

    move/from16 v1, v22

    move/from16 v5, v24

    const/4 v4, 0x3

    const/4 v6, 0x0

    const-wide/16 v10, 0x1

    const/4 v15, 0x2

    goto/16 :goto_2

    :cond_13
    move/from16 v22, v1

    move v10, v2

    move/from16 v24, v5

    add-int/lit8 v1, v22, 0x1

    const/4 v4, 0x3

    const/4 v6, 0x0

    const-wide/16 v10, 0x1

    const/4 v15, 0x2

    goto/16 :goto_1

    :cond_14
    move/from16 v24, v5

    add-int/lit8 v5, v24, 0x1

    const/4 v6, 0x0

    const-wide/16 v10, 0x1

    const/4 v15, 0x2

    goto/16 :goto_0

    .line 21
    :cond_15
    move v10, v2

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    const/high16 v11, 0x3f000000    # 0.5f

    if-eqz v0, :cond_16

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->area:I

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    if-ne v0, v1, :cond_16

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_13
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->x:I

    int-to-float v1, v1

    add-float/2addr v1, v11

    mul-float/2addr v1, v12

    add-float v3, v14, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->y:I

    int-to-float v1, v1

    add-float/2addr v1, v11

    mul-float/2addr v1, v12

    add-float v1, v16, v1

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v12

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const v5, 0x3d23d70a    # 0.04f

    mul-float/2addr v5, v12

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->color:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->code:Ljava/lang/String;

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v12

    add-float/2addr v4, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v5, v12, v1

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->color:I

    sget-object v17, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v18, v7

    move-object/from16 v7, v17

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    move/from16 v7, v18

    goto :goto_13

    :cond_16
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->x:I

    int-to-float v0, v0

    add-float/2addr v0, v11

    mul-float/2addr v0, v12

    add-float/2addr v14, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->y:I

    int-to-float v0, v0

    add-float/2addr v0, v11

    mul-float/2addr v0, v12

    add-float v16, v16, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->d()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v12, v1

    invoke-static {v0, v12}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->facing:I

    const/high16 v2, -0x40800000    # -1.0f

    if-ne v1, v13, :cond_17

    move v1, v10

    goto :goto_14

    :cond_17
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->facing:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_18

    move v1, v2

    goto :goto_14

    :cond_18
    move/from16 v1, v23

    :goto_14
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->facing:I

    if-nez v3, :cond_19

    goto :goto_15

    :cond_19
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->facing:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1a

    move v2, v10

    goto :goto_15

    :cond_1a
    move/from16 v2, v23

    :goto_15
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    mul-float/2addr v1, v0

    add-float v4, v14, v1

    mul-float/2addr v2, v0

    add-float v0, v16, v2

    invoke-virtual {v3, v4, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v0

    sub-float/2addr v14, v1

    mul-float/2addr v2, v0

    sub-float v0, v14, v2

    sub-float v16, v16, v2

    add-float v4, v16, v1

    invoke-virtual {v3, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v14, v2

    sub-float v0, v16, v1

    invoke-virtual {v3, v14, v0}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->remaining(Landroid/graphics/Canvas;)V

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->frames:J

    return-void

    .line 20
    :cond_1b
    :goto_16
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 27
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V
    .locals 8

    .line 9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;

    if-ne v0, p1, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->readNative()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    if-nez v2, :cond_1

    return-void

    :cond_1
    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    sub-long v0, v3, v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->read:J

    iput-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->sampled:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->signature(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;)J

    move-result-wide v4

    iget-wide v6, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->signature:J

    cmp-long v0, v4, v6

    if-eqz v0, :cond_3

    iput-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->signature:J

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method remaining(Landroid/graphics/Canvas;)V
    .locals 19

    .line 22
    move-object/from16 v9, p0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    if-eqz v0, :cond_5

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->area:I

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->d()F

    move-result v10

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float v11, v10, v1

    add-float v12, v0, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42280000    # 42.0f

    invoke-static {v1, v11}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr v0, v1

    sub-float v13, v0, v12

    const/high16 v0, 0x42b40000    # 90.0f

    mul-float/2addr v0, v10

    cmpg-float v0, v13, v0

    if-gez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v1, v10

    add-float/2addr v0, v1

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move/from16 v16, v0

    :cond_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    const-string v1, " gold"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, -0x3db9

    goto :goto_1

    :cond_3
    const v1, -0xb32601

    :goto_1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v0, v10

    sub-float v0, v16, v0

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v10

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual {v8, v12, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v0, 0x41400000    # 12.0f

    mul-float v17, v10, v0

    add-float v3, v12, v17

    const/high16 v0, 0x41500000    # 13.0f

    mul-float/2addr v0, v10

    sub-float v5, v13, v0

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v6, v10, v0

    const v7, -0x1c1201

    sget-object v18, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, v16

    move-object/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    add-float v16, v16, v11

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v0, v0, v17

    cmpl-float v0, v16, v0

    if-lez v0, :cond_2

    return-void

    :cond_4
    move/from16 v0, v16

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 27
    return-void
.end method

.method text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V
    .locals 2

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p7, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
