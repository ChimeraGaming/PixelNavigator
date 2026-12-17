.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;
.super Landroid/view/View;
.source "PoolRadianceTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;
    }
.end annotation


# instance fields
.field volatile active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

.field ageNanos:J

.field analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

.field atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

.field current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

.field detected:Z

.field final frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

.field frames:J

.field final gestures:Landroid/view/GestureDetector;

.field legendFits:Z

.field final mapArea:Landroid/graphics/RectF;

.field mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

.field markerDialog:Landroid/app/AlertDialog;

.field message:Ljava/lang/String;

.field final paint:Landroid/graphics/Paint;

.field panX:F

.field panY:F

.field final pinch:Landroid/view/ScaleGestureDetector;

.field readNanos:J

.field selected:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

.field units:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

.field worldArt:Landroid/graphics/Bitmap;

.field zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 18
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    .line 16
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->units:Ljava/util/Map;

    .line 17
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->zoom:F

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->legendFits:Z

    const-string v0, "Waiting for Pool of Radiance"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->message:Ljava/lang/String;

    .line 18
    const v0, -0xfdf8ef

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->setBackgroundColor(I)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const/high16 v1, -0x1000000

    const/4 v2, -0x1

    const-string v3, "shared/pool_of_radiance_nes/waiting.png"

    invoke-direct {v0, p1, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->gestures:Landroid/view/GestureDetector;

    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method public static configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    .line 41
    instance-of v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->configureReadiness(Landroid/view/View;Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static signature(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)J
    .locals 8

    .line 21
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    mul-int/lit8 v0, v0, 0x29

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    add-int/2addr v0, v1

    int-to-long v0, v0

    const-wide/16 v2, 0x1f

    mul-long/2addr v0, v2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->mode:I

    int-to-long v4, v4

    add-long/2addr v0, v4

    const/16 v4, 0x15d0

    :goto_0
    const/16 v5, 0x1732

    if-ge v4, v5, :cond_1

    const/16 v5, 0x15d2

    if-lt v4, v5, :cond_0

    const/16 v5, 0x15d6

    if-gt v4, v5, :cond_0

    goto :goto_1

    :cond_0
    mul-long/2addr v0, v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    aget-byte v5, v5, v4

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    add-long/2addr v0, v5

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    const/16 v5, 0xdd5

    if-eqz v4, :cond_5

    const/16 v4, 0x2c

    :goto_2
    const/16 v6, 0x32

    if-ge v4, v6, :cond_2

    mul-long/2addr v0, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    aget-byte v6, v6, v4

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    add-long/2addr v0, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    const/16 v4, 0x3c0

    :goto_3
    const/16 v6, 0x3e0

    if-ge v4, v6, :cond_3

    mul-long/2addr v0, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    aget-byte v6, v6, v4

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    add-long/2addr v0, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    const/16 v4, 0x6ca

    :goto_4
    const/16 v6, 0x71a

    if-ge v4, v6, :cond_4

    mul-long/2addr v0, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    aget-byte v6, v6, v4

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    add-long/2addr v0, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_4
    :goto_5
    const/16 v4, 0xf8d

    if-ge v5, v4, :cond_8

    mul-long/2addr v0, v2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-long v6, v4

    add-long/2addr v0, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_5
    const/4 v4, 0x1

    :goto_6
    const/16 v6, 0x751

    if-ge v4, v6, :cond_6

    mul-long/2addr v0, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    aget-byte v6, v6, v4

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    add-long/2addr v0, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_6
    const/16 v4, 0xccd

    :goto_7
    if-ge v4, v5, :cond_7

    mul-long/2addr v0, v2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    aget-byte v6, v6, v4

    and-int/lit16 v6, v6, 0xff

    int-to-long v6, v6

    add-long/2addr v0, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_7
    const/16 v4, 0x1272

    :goto_8
    const/16 v5, 0x13f2

    if-ge v4, v5, :cond_8

    mul-long/2addr v0, v2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    aget-byte v5, v5, v4

    and-int/lit16 v5, v5, 0xff

    int-to-long v5, v5

    add-long/2addr v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_8
    return-wide v0
.end method


# virtual methods
.method analyze(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V
    .locals 20

    .line 22
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    :goto_0
    const/4 v12, 0x0

    :try_start_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, v9, :cond_6

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-nez v4, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v0, 0x0

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iget-boolean v1, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    if-eqz v1, :cond_2

    iget-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    array-length v2, v1

    move v3, v12

    :goto_1
    if-ge v3, v2, :cond_3

    aget-object v6, v1, v3

    iget-object v13, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->prg:[B

    iget-object v14, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->chr:[B

    iget-object v15, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->colors:[I

    iget-object v7, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->ram:[B

    iget-object v0, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->sram:[B

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->slot:I

    const/16 v19, -0x1

    move-object/from16 v16, v7

    move-object/from16 v17, v0

    move/from16 v18, v11

    invoke-static/range {v13 .. v19}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->render([B[B[I[B[BII)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->slot:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->pixels:[I

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->width:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolBattleUnit;->height:I

    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v11, v0, v13}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    iget-boolean v0, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-nez v0, :cond_4

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->hasLayout(I)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    invoke-virtual {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->analyze(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    move-result-object v0

    iget-boolean v1, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v1, :cond_5

    invoke-virtual {v10, v4}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->worldArt(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)Landroid/graphics/Bitmap;

    move-result-object v1

    move-object v6, v0

    move-object v7, v1

    goto :goto_4

    :cond_5
    move-object v6, v0

    :goto_3
    const/4 v7, 0x0

    :goto_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda0;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;Landroid/graphics/Bitmap;)V

    invoke-virtual {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_6
    :goto_5
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, v9, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v0, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v12, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    :goto_6
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_8

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v0, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;)V

    invoke-virtual {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, v9, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v0, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v12, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    goto :goto_6

    :cond_7
    :goto_7
    return-void

    :goto_8
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v1, v9, :cond_8

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v1, :cond_8

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v12, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_8
    throw v0
.end method

.method apply(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)V
    .locals 3

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    if-eq v0, v2, :cond_3

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->panY:F

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->panX:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->dismissPanels()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v2, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eq v0, v2, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->zoom:F

    :cond_3
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->dismissPanels()V

    :cond_4
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->hasLayout(I)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    :cond_6
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->detected:Z

    const-string p1, "Live"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->invalidate()V

    return-void
.end method

.method area()V
    .locals 9

    .line 26
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->d()F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x42280000    # 42.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v3, 0x433e0000    # 190.0f

    mul-float/2addr v3, v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x42a40000    # 82.0f

    mul-float/2addr v2, v0

    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr v7, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v2, :cond_0

    const v2, 0x3f888889

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr v1, v5

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v1

    sub-float v1, v3, v0

    :goto_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    add-float/2addr v0, v1

    add-float/2addr v2, v4

    invoke-virtual {v3, v1, v4, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method battle(Landroid/graphics/Canvas;)V
    .locals 38

    .line 38
    move-object/from16 v9, p0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->d()F

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42280000    # 42.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v1, v10, v11

    sub-float v12, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    div-float v1, v12, v1

    const/high16 v2, 0x41b80000    # 23.0f

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v13

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v11

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v13

    add-float v4, v10, v0

    const v0, 0x3f933333    # 1.15f

    mul-float v5, v13, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "Pool of Radiance"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v9, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->visible(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v8

    const/4 v0, 0x2

    if-gt v8, v0, :cond_2

    move v0, v8

    goto :goto_1

    :cond_2
    const/4 v0, 0x6

    if-gt v8, v0, :cond_3

    const/4 v0, 0x3

    goto :goto_1

    :cond_3
    const/16 v0, 0xc

    if-gt v8, v0, :cond_4

    const/4 v0, 0x4

    goto :goto_1

    :cond_4
    const/4 v0, 0x5

    :goto_1
    const/4 v7, 0x1

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int v0, v8, v6

    sub-int/2addr v0, v7

    div-int/2addr v0, v6

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const v1, 0x40266666    # 2.6f

    mul-float/2addr v1, v13

    add-float v16, v10, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v10

    const/high16 v2, 0x40600000    # 3.5f

    mul-float/2addr v2, v13

    sub-float v17, v1, v2

    int-to-float v1, v6

    div-float v18, v12, v1

    sub-float v1, v17, v16

    int-to-float v0, v0

    div-float v19, v1, v0

    const/4 v5, 0x0

    :goto_2
    const/high16 v20, 0x3f000000    # 0.5f

    const-string v4, " / "

    const-string v3, "HP "

    if-ge v5, v8, :cond_6

    invoke-interface {v14, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    rem-int v0, v5, v6

    int-to-float v0, v0

    mul-float v0, v0, v18

    add-float v21, v10, v0

    div-int v0, v5, v6

    int-to-float v0, v0

    mul-float v0, v0, v19

    add-float v22, v16, v0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->actorName(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;)Ljava/lang/String;

    move-result-object v23

    div-float v0, v18, v11

    add-float v24, v21, v0

    add-float v25, v22, v13

    sub-float v26, v18, v13

    const v0, 0x3f666666    # 0.9f

    mul-float v27, v13, v0

    const v28, -0x1c1201

    sget-object v29, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v15, v2

    move-object/from16 v2, v23

    move-object/from16 v30, v3

    move/from16 v3, v24

    move-object/from16 v31, v4

    move/from16 v4, v25

    move/from16 v23, v5

    move/from16 v5, v26

    move/from16 v25, v6

    move/from16 v6, v27

    move/from16 v7, v28

    move/from16 v26, v8

    move-object/from16 v8, v29

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->units:Ljava/util/Map;

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->slot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    mul-float v1, v13, v11

    sub-float v1, v18, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v13

    sub-float v2, v19, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    sub-float v1, v19, v3

    div-float/2addr v1, v11

    add-float v1, v22, v1

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v18, v2

    div-float/2addr v5, v11

    add-float v5, v21, v5

    add-float v2, v18, v2

    div-float/2addr v2, v11

    add-float v2, v21, v2

    add-float/2addr v3, v1

    invoke-direct {v4, v5, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v7, p1

    invoke-virtual {v7, v0, v2, v4, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_5
    move-object/from16 v7, p1

    const/4 v8, 0x0

    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, v30

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v5, v31

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-float v22, v22, v19

    sub-float v4, v22, v13

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v5, v13, v0

    const v6, -0x514334

    sget-object v27, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v24

    move-object/from16 v7, v27

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const v0, 0x3e0f5c29    # 0.14f

    mul-float v0, v0, v18

    add-float v0, v21, v0

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v1, v1, v18

    add-float v21, v21, v1

    mul-float v20, v20, v13

    sub-float v1, v22, v20

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0xd9cab9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v2, v13

    add-float/2addr v2, v1

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v32, p1

    move/from16 v33, v0

    move/from16 v34, v1

    move/from16 v35, v21

    move/from16 v36, v2

    move-object/from16 v37, v3

    invoke-virtual/range {v32 .. v37}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0xaa2701

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v21, v21, v0

    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->hp:I

    int-to-float v3, v3

    iget v4, v15, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->maxHp:I

    const/4 v7, 0x1

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v21, v21, v3

    add-float v35, v0, v21

    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v37, v3

    invoke-virtual/range {v32 .. v37}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v23, 0x1

    move/from16 v6, v25

    move/from16 v8, v26

    goto/16 :goto_2

    :cond_6
    move-object v6, v3

    move-object v5, v4

    move/from16 v26, v8

    const/4 v8, 0x0

    if-nez v26, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v3, v0, v11

    add-float v16, v16, v17

    div-float v4, v16, v11

    const v7, -0x514334

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "Resolving encounter"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v14, v5

    move v5, v13

    move-object v15, v6

    move v6, v7

    move-object v7, v11

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    goto :goto_4

    :cond_7
    move-object v14, v5

    move-object v15, v6

    :goto_4
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    array-length v0, v0

    int-to-float v0, v0

    div-float/2addr v12, v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v10

    const v1, 0x3fd9999a    # 1.7f

    mul-float/2addr v1, v13

    sub-float v11, v0, v1

    :goto_5
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    array-length v0, v0

    if-ge v8, v0, :cond_8

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;

    aget-object v7, v0, v8

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->actorName(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;)Ljava/lang/String;

    move-result-object v2

    int-to-float v0, v8

    add-float v0, v0, v20

    mul-float/2addr v0, v12

    add-float v16, v10, v0

    sub-float v5, v12, v13

    const v0, 0x3f3851ec    # 0.72f

    mul-float v6, v13, v0

    const v17, -0x514334

    sget-object v18, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v16

    move v4, v11

    move-object v9, v7

    move/from16 v7, v17

    move/from16 v17, v8

    move-object/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->hp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->maxHp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v0, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v13

    add-float v4, v11, v0

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float v5, v13, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    add-int/lit8 v8, v17, 0x1

    move-object/from16 v9, p0

    goto :goto_5

    :cond_8
    return-void
.end method

.method contains(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;)Z
    .locals 5

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->source:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->source:I

    if-ne v3, v4, :cond_1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->x:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->x:I

    if-ne v3, v4, :cond_1

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->y:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->y:I

    if-ne v2, v3, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method d()F
    .locals 1

    .line 25
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method public dismissPanels()V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->markerDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    return-void
.end method

.method fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V
    .locals 9

    .line 29
    move-object v8, p0

    move v0, p6

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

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

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    return-void
.end method

.method geometry()[F
    .locals 5

    .line 27
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->area()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    const/16 v1, 0x10

    if-eqz v0, :cond_0

    const/16 v0, 0x30

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v2, :cond_1

    const/16 v1, 0x2d

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->zoom:F

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    mul-float/2addr v0, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    sub-float/2addr v3, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    int-to-float v1, v1

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->zoom:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->worldX:I

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->x:I

    :goto_1
    int-to-float v1, v1

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v1, v3

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->worldY:I

    goto :goto_2

    :cond_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->y:I

    :goto_2
    int-to-float v4, v4

    add-float/2addr v4, v3

    mul-float/2addr v4, v2

    sub-float/2addr v1, v4

    move v3, v0

    move v0, v1

    :cond_4
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->panX:F

    add-float/2addr v3, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->panY:F

    add-float/2addr v0, v1

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v4, 0x0

    aput v2, v1, v4

    const/4 v2, 0x1

    aput v3, v1, v2

    const/4 v2, 0x2

    aput v0, v1, v2

    return-object v1
.end method

.method public getDrawAgeNanos()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->ageNanos:J

    return-wide v0
.end method

.method public getReadNanos()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->readNanos:J

    return-wide v0
.end method

.method public getRenderedFrames()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frames:J

    return-wide v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->detected:Z

    return v0
.end method

.method hold(FF)V
    .locals 6

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->geometry()[F

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v1, :cond_2

    const/16 v1, 0x30

    goto :goto_0

    :cond_2
    const/16 v1, 0x10

    :goto_0
    const/4 v2, 0x1

    aget v2, v0, v2

    sub-float/2addr p1, v2

    const/4 v2, 0x0

    aget v3, v0, v2

    div-float/2addr p1, v3

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int p1, v3

    const/4 v3, 0x2

    aget v3, v0, v3

    sub-float/2addr p2, v3

    aget v0, v0, v2

    div-float/2addr p2, v0

    float-to-double v3, p2

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int p2, v3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->cells:Ljava/util/Set;

    mul-int v5, p2, v1

    add-int/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->dismissPanels()V

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    :try_start_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p2, v3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    invoke-virtual {v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->describe(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->richText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Close"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->markerDialog:Landroid/app/AlertDialog;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->markerDialog:Landroid/app/AlertDialog;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    invoke-virtual {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->performHapticFeedback(I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->dismissPanels()V

    :cond_4
    :goto_1
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 7

    .line 44
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->message:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v4, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    const-string v2, "Pool of Radiance"

    const-string v3, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method public isMapLegendFitting()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->legendFits:Z

    return v0
.end method

.method synthetic lambda$analyze$6$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, p1, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    if-eq p1, v0, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean p1, p2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    if-eqz p1, :cond_1

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->units:Ljava/util/Map;

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_2

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->worldArt:Landroid/graphics/Bitmap;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->selected:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->contains(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->dismissPanels()V

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->invalidate()V

    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$analyze$7$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;)V
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Map connected. Event details are unavailable."

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$analyze$8$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V
    .locals 0

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analyze(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V
    .locals 0

    .line 19
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Ljava/lang/Exception;)V
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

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
    const-string p1, "Download the Pool of Radiance maps, then reopen the companion."

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->message:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->updateReadiness(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->invalidate()V

    :cond_1
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$3$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;)V
    .locals 9

    .line 19
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;-><init>(Landroid/content/Context;)V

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

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->client:Ljava/lang/Object;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->post(Ljava/lang/Runnable;)Z

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->close()V

    :goto_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;)V
    .locals 4

    .line 20
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, p1, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->read:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->readNanos:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->sampled:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->ageNanos:J

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$5$com-chimeragaming-pixelnavigator-games-poolradiance-PoolRadianceTrackingView(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analyze(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    return-void
.end method

.method legend(Landroid/graphics/Canvas;)V
    .locals 26

    .line 30
    move-object/from16 v9, p0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->d()F

    move-result v10

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float v11, v10, v0

    const/high16 v0, 0x42280000    # 42.0f

    invoke-static {v0, v11}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v0, 0x41900000    # 18.0f

    mul-float v13, v10, v0

    add-float v8, v12, v13

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v12

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr v1, v10

    sub-float v14, v0, v1

    const/4 v0, 0x1

    iput-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->legendFits:Z

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v5, v10, v0

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "MAP"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move v4, v8

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr v0, v10

    add-float/2addr v8, v0

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v0, :cond_0

    const-string v0, "Wilderness"

    goto :goto_0

    :cond_0
    const-string v0, "Pool of Radiance"

    :goto_0
    move-object v2, v0

    const/high16 v0, 0x41400000    # 12.0f

    mul-float v15, v10, v0

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move v4, v8

    move v5, v15

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v0, v10

    add-float/2addr v8, v0

    const-string v24, "?  Interaction"

    const-string v25, "Current position"

    const-string v16, "Door / passage"

    const-string v17, "Blocked / guarded"

    const-string v18, "U  Stairs up"

    const-string v19, "D  Stairs down"

    const-string v20, "S  Stairs / ladder"

    const-string v21, "T  Area transition"

    const-string v22, "I  Items"

    const-string v23, "!  Encounter / hazard"

    filled-new-array/range {v16 .. v25}, [Ljava/lang/String;

    move-result-object v16

    const/4 v7, 0x0

    move/from16 v17, v8

    move v8, v7

    :goto_1
    const/16 v0, 0xa

    if-ge v8, v0, :cond_8

    aget-object v2, v16, v8

    const-string v0, "Blocked"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, -0x3db9

    :goto_2
    move/from16 v18, v0

    goto :goto_5

    :cond_1
    const-string v0, "!"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, -0x5b95

    goto :goto_2

    :cond_2
    const-string v0, "Door"

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "I "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_4

    :cond_3
    const-string v0, "U "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "D "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "S "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "T "

    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    const v0, -0x516701

    goto :goto_2

    :cond_5
    :goto_3
    const v0, -0x7f1f4e

    goto :goto_2

    :cond_6
    :goto_4
    const v0, -0xb32601

    goto :goto_2

    :goto_5
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v1, v14

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7

    iput-boolean v7, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->legendFits:Z

    :cond_7
    sget-object v19, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    move/from16 v4, v17

    move v5, v14

    move v6, v15

    move/from16 v20, v7

    move/from16 v7, v18

    move/from16 v18, v8

    move-object/from16 v8, v19

    invoke-virtual/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->fitted(Landroid/graphics/Canvas;Ljava/lang/String;FFFFILandroid/graphics/Paint$Align;)V

    add-float v17, v17, v11

    add-int/lit8 v8, v18, 0x1

    move/from16 v7, v20

    goto/16 :goto_1

    :cond_8
    add-float v4, v17, v13

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, v10, v0

    const v6, -0x514334

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const-string v2, "Hold a marker"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v12

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 19
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->readerWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 43
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->dismissPanels()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    .line 31
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-eqz v0, :cond_2d

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    if-nez v0, :cond_0

    move-object v15, v9

    goto/16 :goto_21

    :cond_0
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->getHeight()I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v6, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->setBounds(IIII)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frame:Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/DungeonCrawlerFrame;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    const-wide/16 v10, 0x1

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->battle(Landroid/graphics/Canvas;)V

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frames:J

    add-long/2addr v0, v10

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frames:J

    return-void

    :cond_1
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    if-nez v0, :cond_2

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, v9, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->area()V

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->legend(Landroid/graphics/Canvas;)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->geometry()[F

    move-result-object v0

    aget v12, v0, v6

    const/4 v13, 0x1

    aget v14, v0, v13

    const/4 v15, 0x2

    aget v7, v0, v15

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapArea:Landroid/graphics/RectF;

    invoke-virtual {v9, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    const/4 v5, -0x1

    const/4 v4, 0x3

    const v3, -0xe7d7c8

    const/16 v16, 0x0

    if-eqz v0, :cond_4

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->worldArt:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->worldArt:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v6, 0x42400000    # 48.0f

    mul-float/2addr v6, v12

    add-float/2addr v6, v14

    const/high16 v17, 0x42340000    # 45.0f

    mul-float v17, v17, v12

    add-float v2, v7, v17

    invoke-direct {v1, v14, v7, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v9, v0, v6, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_3
    const/high16 v10, 0x3f800000    # 1.0f

    goto/16 :goto_1b

    :cond_4
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x41800000    # 16.0f

    mul-float/2addr v0, v12

    add-float v17, v14, v0

    add-float v19, v7, v0

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v14

    move-object v11, v2

    const/high16 v10, 0x3f800000    # 1.0f

    move v2, v7

    move/from16 v3, v17

    move v10, v4

    move/from16 v4, v19

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v11, v6

    :goto_0
    const/16 v5, 0x10

    if-ge v11, v5, :cond_25

    move v4, v6

    :goto_1
    if-ge v4, v5, :cond_24

    move v3, v6

    :goto_2
    const/4 v2, 0x4

    if-ge v3, v2, :cond_23

    .line 32
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v0, v1, v4, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->boundary(IIII)I

    move-result v1

    if-nez v1, :cond_5

    move v15, v3

    move v13, v4

    move/from16 v22, v5

    :goto_3
    const/high16 v10, 0x3f800000    # 1.0f

    goto/16 :goto_1a

    :cond_5
    int-to-float v0, v4

    mul-float/2addr v0, v12

    add-float/2addr v0, v14

    int-to-float v6, v11

    mul-float/2addr v6, v12

    add-float/2addr v6, v7

    if-ne v3, v13, :cond_6

    add-float v19, v0, v12

    goto :goto_4

    :cond_6
    move/from16 v19, v0

    :goto_4
    if-ne v3, v15, :cond_7

    add-float v21, v6, v12

    goto :goto_5

    :cond_7
    move/from16 v21, v6

    :goto_5
    if-ne v3, v10, :cond_8

    goto :goto_6

    :cond_8
    add-float/2addr v0, v12

    :goto_6
    if-nez v3, :cond_9

    goto :goto_7

    :cond_9
    add-float/2addr v6, v12

    :goto_7
    if-ne v3, v13, :cond_a

    move/from16 v22, v13

    goto :goto_8

    :cond_a
    if-ne v3, v10, :cond_b

    const/16 v22, -0x1

    goto :goto_8

    :cond_b
    const/16 v22, 0x0

    :goto_8
    add-int v10, v4, v22

    if-ne v3, v15, :cond_c

    move/from16 v22, v13

    goto :goto_9

    :cond_c
    if-nez v3, :cond_d

    const/16 v22, -0x1

    goto :goto_9

    :cond_d
    const/16 v22, 0x0

    :goto_9
    add-int v15, v11, v22

    if-ltz v10, :cond_15

    if-ge v10, v5, :cond_15

    if-ltz v15, :cond_15

    if-ge v15, v5, :cond_15

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    add-int/lit8 v23, v3, 0x2

    rem-int/lit8 v9, v23, 0x4

    invoke-virtual {v5, v13, v10, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->boundary(IIII)I

    move-result v5

    if-ge v5, v2, :cond_f

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget-object v13, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v5, v13, v10, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->permission(IIII)I

    move-result v5

    if-lez v5, :cond_e

    goto :goto_a

    :cond_e
    const/4 v5, 0x0

    goto :goto_b

    :cond_f
    :goto_a
    const/4 v5, 0x1

    :goto_b
    if-ge v1, v2, :cond_11

    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v9, v10, v4, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->permission(IIII)I

    move-result v9

    if-lez v9, :cond_10

    goto :goto_c

    :cond_10
    const/4 v9, 0x0

    goto :goto_d

    :cond_11
    :goto_c
    const/4 v9, 0x1

    :goto_d
    if-eq v5, v9, :cond_15

    const v5, 0x3d6147ae    # 0.055f

    mul-float/2addr v5, v12

    if-nez v3, :cond_12

    add-float v21, v21, v5

    add-float/2addr v6, v5

    goto :goto_e

    :cond_12
    const/4 v9, 0x1

    if-ne v3, v9, :cond_13

    sub-float v19, v19, v5

    sub-float/2addr v0, v5

    goto :goto_e

    :cond_13
    const/4 v9, 0x2

    if-ne v3, v9, :cond_14

    sub-float v21, v21, v5

    sub-float/2addr v6, v5

    goto :goto_e

    :cond_14
    add-float v19, v19, v5

    add-float/2addr v0, v5

    :cond_15
    :goto_e
    move v9, v6

    move v6, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v5, -0x413830

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v5, 0x3d03126f    # 0.032f

    mul-float/2addr v5, v12

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v10, v1

    move/from16 v1, v19

    move v13, v2

    move/from16 v2, v21

    move v15, v3

    move v3, v6

    move v13, v4

    move v4, v9

    const/16 v22, 0x10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->atlas:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    invoke-virtual {v0, v1, v13, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;->permission(IIII)I

    move-result v0

    const/4 v1, 0x4

    if-ge v10, v1, :cond_16

    if-nez v0, :cond_16

    goto/16 :goto_3

    :cond_16
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    if-eqz v1, :cond_17

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->layout:I

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    if-ne v1, v2, :cond_17

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->boundary:[I

    mul-int/lit8 v1, v11, 0x10

    add-int/2addr v1, v13

    const/4 v2, 0x4

    mul-int/2addr v1, v2

    add-int/2addr v1, v15

    aget v0, v0, v1

    move v10, v0

    goto :goto_f

    :cond_17
    if-nez v0, :cond_18

    const/4 v10, 0x1

    goto :goto_f

    :cond_18
    const/4 v10, 0x0

    :goto_f
    add-float v19, v19, v6

    const/high16 v0, 0x40000000    # 2.0f

    div-float v19, v19, v0

    add-float v21, v21, v9

    div-float v21, v21, v0

    const v0, 0x3e3851ec    # 0.18f

    mul-float v6, v12, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v9, -0xe7d7c8

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3de147ae    # 0.11f

    mul-float/2addr v1, v12

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    rem-int/lit8 v5, v15, 0x2

    if-nez v5, :cond_19

    move v0, v6

    goto :goto_10

    :cond_19
    move/from16 v0, v16

    :goto_10
    sub-float v1, v19, v0

    const/4 v0, 0x1

    if-ne v5, v0, :cond_1a

    move v0, v6

    goto :goto_11

    :cond_1a
    move/from16 v0, v16

    :goto_11
    sub-float v2, v21, v0

    if-nez v5, :cond_1b

    move v0, v6

    goto :goto_12

    :cond_1b
    move/from16 v0, v16

    :goto_12
    add-float v3, v19, v0

    const/4 v0, 0x1

    if-ne v5, v0, :cond_1c

    move v0, v6

    goto :goto_13

    :cond_1c
    move/from16 v0, v16

    :goto_13
    add-float v4, v21, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v20, v0

    move-object/from16 v0, p1

    move v9, v5

    move-object/from16 v5, v20

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    if-nez v10, :cond_1d

    const v1, -0xb32601

    goto :goto_14

    :cond_1d
    const/16 v1, -0x3db9

    :goto_14
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, v12

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-nez v9, :cond_1e

    move v0, v6

    goto :goto_15

    :cond_1e
    move/from16 v0, v16

    :goto_15
    sub-float v1, v19, v0

    const/4 v0, 0x1

    if-ne v9, v0, :cond_1f

    move v0, v6

    goto :goto_16

    :cond_1f
    move/from16 v0, v16

    :goto_16
    sub-float v2, v21, v0

    if-nez v9, :cond_20

    move v0, v6

    goto :goto_17

    :cond_20
    move/from16 v0, v16

    :goto_17
    add-float v3, v19, v0

    const/4 v0, 0x1

    if-ne v9, v0, :cond_21

    move v0, v6

    goto :goto_18

    :cond_21
    move/from16 v0, v16

    :goto_18
    add-float v4, v21, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3db851ec    # 0.09f

    if-nez v9, :cond_22

    sub-float v3, v19, v6

    mul-float/2addr v0, v12

    sub-float v9, v21, v0

    add-float v18, v21, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v3

    move v2, v9

    move/from16 v4, v18

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v19, v6

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move v1, v3

    goto :goto_19

    :cond_22
    mul-float/2addr v0, v12

    sub-float v9, v19, v0

    sub-float v4, v21, v6

    add-float v18, v19, v0

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v9

    move v2, v4

    move/from16 v3, v18

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v4, v21, v6

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move v2, v4

    :goto_19
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 31
    :goto_1a
    add-int/lit8 v3, v15, 0x1

    move-object/from16 v9, p1

    move v4, v13

    move/from16 v5, v22

    const/4 v6, 0x0

    const/4 v10, 0x3

    const/4 v13, 0x1

    const/4 v15, 0x2

    goto/16 :goto_2

    :cond_23
    move v13, v4

    move/from16 v22, v5

    const/high16 v10, 0x3f800000    # 1.0f

    add-int/lit8 v4, v13, 0x1

    move-object/from16 v9, p1

    const/4 v6, 0x0

    const/4 v10, 0x3

    const/4 v13, 0x1

    const/4 v15, 0x2

    goto/16 :goto_1

    :cond_24
    const/high16 v10, 0x3f800000    # 1.0f

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v9, p1

    const/4 v6, 0x0

    const/4 v10, 0x3

    const/4 v13, 0x1

    const/4 v15, 0x2

    goto/16 :goto_0

    :cond_25
    const/high16 v10, 0x3f800000    # 1.0f

    .line 33
    :goto_1b
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    const/high16 v9, 0x3f000000    # 0.5f

    if-eqz v0, :cond_26

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->region:I

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    if-ne v0, v1, :cond_26

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->layout:I

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    if-ne v0, v1, :cond_26

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->analysis:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->events:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->x:I

    int-to-float v1, v1

    add-float/2addr v1, v9

    mul-float/2addr v1, v12

    add-float v3, v14, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->y:I

    int-to-float v1, v1

    add-float/2addr v1, v9

    mul-float/2addr v1, v12

    add-float/2addr v1, v7

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v13, -0xe7d7c8

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v12

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const v5, 0x3d23d70a    # 0.04f

    mul-float/2addr v5, v12

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->color:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v15, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->code:Ljava/lang/String;

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v12

    add-float/2addr v4, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v5, v12, v1

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;->color:I

    sget-object v17, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v18, v7

    move-object/from16 v7, v17

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    move/from16 v7, v18

    goto :goto_1c

    :cond_26
    move-object/from16 v15, p1

    move/from16 v18, v7

    .line 34
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v0, :cond_27

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->worldX:I

    goto :goto_1d

    :cond_27
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->x:I

    :goto_1d
    int-to-float v0, v0

    add-float/2addr v0, v9

    mul-float/2addr v0, v12

    add-float/2addr v14, v0

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    if-eqz v0, :cond_28

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->worldY:I

    goto :goto_1e

    :cond_28
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->y:I

    :goto_1e
    int-to-float v0, v0

    add-float/2addr v0, v9

    mul-float/2addr v0, v12

    add-float v7, v18, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->d()F

    move-result v1

    mul-float/2addr v1, v0

    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v12, v0

    invoke-static {v1, v12}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->facing:I

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v3, 0x1

    if-ne v1, v3, :cond_29

    move v1, v10

    goto :goto_1f

    :cond_29
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->facing:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_2a

    move v1, v2

    goto :goto_1f

    :cond_2a
    move/from16 v1, v16

    :goto_1f
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->facing:I

    if-nez v3, :cond_2b

    goto :goto_20

    :cond_2b
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->mapState:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->facing:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2c

    move v2, v10

    goto :goto_20

    :cond_2c
    move/from16 v2, v16

    :goto_20
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    mul-float/2addr v1, v0

    add-float v4, v14, v1

    mul-float/2addr v2, v0

    add-float v0, v7, v2

    invoke-virtual {v3, v4, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v0

    sub-float/2addr v14, v1

    mul-float/2addr v2, v0

    sub-float v0, v14, v2

    sub-float/2addr v7, v2

    add-float v4, v7, v1

    invoke-virtual {v3, v0, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v14, v2

    sub-float/2addr v7, v1

    invoke-virtual {v3, v14, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v15, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->frames:J

    .line 35
    return-void

    .line 31
    :cond_2d
    move-object v15, v9

    :goto_21
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->waiting:Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;

    invoke-virtual {v0, v15, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameWaitingArt;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->battle:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->performClick()Z

    :cond_1
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 42
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method poll(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V
    .locals 8

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;

    if-ne v0, p1, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->readNative()Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    if-nez v2, :cond_1

    return-void

    :cond_1
    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    sub-long v0, v3, v0

    iput-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->read:J

    iput-wide v3, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->sampled:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->signature(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;)J

    move-result-wide v4

    iget-wide v6, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->signature:J

    cmp-long v0, v4, v6

    if-eqz v0, :cond_3

    iput-wide v4, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->signature:J

    iput-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisPending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analyzing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;->analysisWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView$Session;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 44
    return-void
.end method

.method text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p7, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p7, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method visible(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;)Z
    .locals 4

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->read(I)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    const/16 v2, 0x16

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->read(I)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    const/16 v2, 0x17

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->read(I)I

    move-result v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    const/16 v3, 0x18

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->read(I)I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->x:I

    mul-int/lit8 v2, v2, 0x10

    sub-int/2addr v2, v1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;->y:I

    mul-int/lit8 p1, p1, 0x10

    sub-int/2addr p1, v0

    const/16 v0, -0x20

    if-lt v2, v0, :cond_0

    const/16 v1, 0x100

    if-ge v2, v1, :cond_0

    if-lt p1, v0, :cond_0

    const/16 v0, 0xc0

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
