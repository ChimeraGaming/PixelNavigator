.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
.super Ljava/lang/Object;
.source "TreJohtoNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;
    }
.end annotation


# static fields
.field private static final BG2_SCROLL:J = 0x4000014L

.field private static final GMAIN_FLAGS:J = 0x3003719L

.field private static final OAM:J = 0x7000000L

.field private static final OBJ_PALETTE:J = 0x5000200L

.field private static final OBJ_VRAM:J = 0x6010000L


# instance fields
.field private activeSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private batchMethod:Ljava/lang/reflect/Method;

.field private batchUnavailable:Z

.field private closed:Z

.field private fieldGeneration:J

.field private frameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private frameWorker:Ljava/util/concurrent/ExecutorService;

.field private frameWorkerRunning:Z

.field private group:I

.field private invalidationView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private lastPlayerSlot:I

.field private lastScreenX:I

.field private lastScreenY:I

.field private lastScrollX:I

.field private lastScrollY:I

.field private lastTileX:I

.field private lastTileY:I

.field private livePlayerFrame:Landroid/graphics/Bitmap;

.field private livePlayerPosition:Landroid/graphics/PointF;

.field private livePlayerSlot:I

.field private final motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

.field private final npcMisses:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final npcPositions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final npcTrackers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;",
            ">;"
        }
    .end annotation
.end field

.field private number:I

.field private oamFrame:[B

.field private pairConstructor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

.field private playerAttribute:I

.field private screenX:I

.field private screenY:I

.field private stationarySamples:I


# direct methods
.method public static synthetic $r8$lambda$Or7Y7xMpDBtSxxIcc5F-CokydhI(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->consumeFrames()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    .line 32
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->group:I

    .line 33
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->number:I

    .line 34
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    .line 35
    const/16 v1, 0x78

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    .line 36
    const/16 v1, 0x58

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    .line 37
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollX:I

    .line 38
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollY:I

    .line 39
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenX:I

    .line 40
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenY:I

    .line 41
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastPlayerSlot:I

    .line 42
    const/high16 v1, -0x80000000

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileX:I

    .line 43
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileY:I

    .line 47
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    .line 48
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    .line 49
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    .line 50
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    return-void
.end method

.method private changedNpcFrames(Ljava/util/List;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation

    .line 286
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 287
    if-eqz p1, :cond_5

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 288
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 289
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v3

    if-nez v3, :cond_1

    .line 290
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v3

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v3, v4, :cond_1

    .line 291
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v3

    if-ltz v3, :cond_1

    .line 292
    invoke-static {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->hasConflictingSlot(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    if-eqz v3, :cond_1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    .line 294
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v5

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    iget v7, v3, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    iget v8, v3, Landroid/graphics/PointF;->y:F

    .line 296
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v9

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v10

    .line 294
    invoke-static/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion;->position([BIIFFII)[F

    move-result-object v3

    if-nez v3, :cond_2

    .line 296
    goto :goto_0

    .line 297
    :cond_2
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v3

    mul-int/lit8 v3, v3, 0x8

    .line 298
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    add-int/lit8 v5, v3, 0x2

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v4

    .line 299
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    add-int/lit8 v6, v3, 0x4

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v5

    .line 300
    const v6, 0xfe00

    and-int/2addr v4, v6

    shl-int/lit8 v4, v4, 0x10

    xor-int/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    add-int/lit8 v3, v3, 0x1

    aget-byte v3, v5, v3

    and-int/lit16 v3, v3, 0xc0

    shl-int/lit8 v3, v3, 0x8

    xor-int/2addr v3, v4

    .line 302
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveFrameKey()I

    move-result v4

    if-eq v3, v4, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 303
    :cond_3
    goto/16 :goto_0

    .line 304
    :cond_4
    return-object v0

    .line 287
    :cond_5
    :goto_1
    return-object v0
.end method

.method private static composeSurfPixels([I[III[I)[I
    .locals 10

    .line 576
    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 577
    add-int/lit8 v2, p2, 0x20

    const/16 v3, 0x20

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 578
    sub-int/2addr v2, v1

    .line 579
    add-int/lit8 v4, p3, 0x20

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 580
    mul-int v5, v2, v4

    new-array v5, v5, [I

    .line 581
    move v6, v0

    :goto_0
    if-ge v6, v3, :cond_2

    .line 582
    move v7, v0

    :goto_1
    if-ge v7, v3, :cond_1

    .line 583
    mul-int/lit8 v8, v6, 0x20

    add-int/2addr v8, v7

    aget v8, p1, v8

    .line 584
    if-eqz v8, :cond_0

    add-int v9, v6, p3

    mul-int/2addr v9, v2

    add-int/2addr v9, v7

    add-int/2addr v9, p2

    sub-int/2addr v9, v1

    aput v8, v5, v9

    .line 582
    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 581
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 587
    :cond_2
    move p1, v0

    :goto_2
    if-ge p1, v3, :cond_5

    .line 588
    move p2, v0

    :goto_3
    if-ge p2, v3, :cond_4

    .line 589
    mul-int/lit8 p3, p1, 0x20

    add-int/2addr p3, p2

    aget p3, p0, p3

    .line 590
    if-eqz p3, :cond_3

    mul-int v6, p1, v2

    add-int/2addr v6, p2

    sub-int/2addr v6, v1

    aput p3, v5, v6

    .line 588
    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 587
    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 593
    :cond_5
    aput v2, p4, v0

    .line 594
    const/4 p0, 0x1

    aput v4, p4, p0

    .line 595
    return-object v5
.end method

.method private consumeFrames()V
    .locals 9

    .line 329
    nop

    :goto_0
    monitor-enter p0

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    .line 331
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    .line 332
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->closed:Z

    const/4 v3, 0x0

    if-nez v2, :cond_10

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 336
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 337
    nop

    .line 339
    :try_start_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->oam:[B

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->playerSlot:I

    invoke-direct {p0, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->decodeFrame(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[BI)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 342
    goto :goto_1

    .line 340
    :catch_0
    move-exception v2

    move-object v2, v1

    .line 343
    :goto_1
    nop

    .line 344
    monitor-enter p0

    .line 345
    :try_start_2
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->closed:Z

    if-nez v4, :cond_f

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->generation:J

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    cmp-long v4, v4, v6

    if-eqz v4, :cond_1

    goto/16 :goto_a

    .line 346
    :cond_1
    if-eqz v2, :cond_5

    .line 347
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->bitmap:Landroid/graphics/Bitmap;

    .line 348
    invoke-virtual {v4, v5}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->player:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->player:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 350
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveFrameKey()I

    move-result v4

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->signature:I

    if-eq v4, v5, :cond_2

    goto :goto_2

    :cond_2
    move v4, v3

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v4, 0x1

    .line 351
    :goto_3
    if-eqz v4, :cond_4

    .line 352
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->bitmap:Landroid/graphics/Bitmap;

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;

    .line 353
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->player:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    if-eqz v5, :cond_6

    .line 354
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->player:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->bitmap:Landroid/graphics/Bitmap;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->signature:I

    invoke-virtual {v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveFrame(Landroid/graphics/Bitmap;I)V

    goto :goto_4

    .line 356
    :cond_4
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_4

    .line 346
    :cond_5
    move v4, v3

    .line 359
    :cond_6
    :goto_4
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 360
    nop

    .line 361
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->changedNpcs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 362
    monitor-enter p0

    .line 363
    :try_start_3
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->closed:Z

    if-nez v2, :cond_8

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->generation:J

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    cmp-long v2, v5, v7

    if-eqz v2, :cond_7

    goto :goto_5

    .line 364
    :cond_7
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 366
    :try_start_4
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->oam:[B

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->changedNpcs:Ljava/util/List;

    invoke-static {v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->refresh(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[BLjava/util/List;)I

    move-result v3
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    .line 370
    goto :goto_6

    .line 368
    :catch_1
    move-exception v2

    goto :goto_6

    .line 363
    :cond_8
    :goto_5
    :try_start_5
    monitor-exit p0

    goto/16 :goto_0

    .line 364
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0

    .line 373
    :cond_9
    :goto_6
    monitor-enter p0

    .line 374
    :try_start_6
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->closed:Z

    if-nez v2, :cond_e

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->generation:J

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    cmp-long v0, v5, v7

    if-eqz v0, :cond_a

    goto :goto_9

    .line 375
    :cond_a
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->invalidationView:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_b

    :goto_7
    goto :goto_8

    :cond_b
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->invalidationView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    goto :goto_7

    .line 376
    :goto_8
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 377
    if-eqz v1, :cond_d

    if-nez v4, :cond_c

    if-lez v3, :cond_d

    :cond_c
    invoke-virtual {v1}, Landroid/view/View;->postInvalidate()V

    .line 378
    :cond_d
    goto/16 :goto_0

    .line 374
    :cond_e
    :goto_9
    :try_start_7
    monitor-exit p0

    goto/16 :goto_0

    .line 376
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0

    .line 345
    :cond_f
    :goto_a
    :try_start_8
    monitor-exit p0

    goto/16 :goto_0

    .line 359
    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v0

    .line 333
    :cond_10
    :goto_b
    :try_start_9
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorkerRunning:Z

    .line 334
    monitor-exit p0

    return-void

    .line 336
    :catchall_3
    move-exception v0

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    throw v0
.end method

.method private decodeFrame(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[BI)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;
    .locals 29

    .line 421
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    mul-int/lit8 v2, p3, 0x8

    .line 422
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v3

    .line 423
    add-int/lit8 v4, v2, 0x2

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v4

    .line 424
    add-int/lit8 v5, v2, 0x4

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v5

    .line 425
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->dimensions(II)[I

    move-result-object v6

    .line 426
    const/4 v7, 0x0

    if-nez v6, :cond_0

    return-object v7

    .line 427
    :cond_0
    and-int/lit16 v8, v5, 0x3ff

    mul-int/lit8 v8, v8, 0x20

    .line 428
    const/4 v9, 0x0

    aget v10, v6, v9

    const/4 v11, 0x1

    aget v12, v6, v11

    mul-int/2addr v10, v12

    const/4 v12, 0x2

    div-int/2addr v10, v12

    .line 429
    invoke-static/range {p2 .. p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->surfCompanionSlot([BI)I

    move-result v13

    .line 430
    const/4 v14, -0x1

    if-gez v13, :cond_1

    move v15, v14

    goto :goto_0

    :cond_1
    mul-int/lit8 v15, v13, 0x8

    .line 431
    :goto_0
    if-gez v15, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v14, v15, 0x4

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v14

    .line 432
    :goto_1
    if-gez v14, :cond_3

    move v14, v8

    goto :goto_2

    :cond_3
    and-int/lit16 v14, v14, 0x3ff

    mul-int/lit8 v14, v14, 0x20

    .line 433
    :goto_2
    if-gez v13, :cond_4

    move/from16 v17, v9

    goto :goto_3

    :cond_4
    const/16 v17, 0x200

    .line 434
    :goto_3
    invoke-static {v8, v14}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 435
    add-int/2addr v10, v8

    add-int v9, v14, v17

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    sub-int/2addr v9, v11

    .line 436
    add-int v10, v11, v9

    const v12, 0x8000

    if-le v10, v12, :cond_5

    return-object v7

    .line 437
    :cond_5
    const-wide/32 v18, 0x6010000

    move v12, v8

    int-to-long v7, v11

    add-long v7, v7, v18

    move/from16 v19, v2

    const/4 v10, 0x2

    new-array v2, v10, [J

    const/4 v10, 0x0

    aput-wide v7, v2, v10

    move/from16 v20, v14

    move v10, v15

    const-wide/32 v14, 0x5000200

    const/16 v16, 0x1

    aput-wide v14, v2, v16

    const/16 v14, 0x200

    filled-new-array {v9, v14}, [I

    move-result-object v15

    move-object/from16 v14, p0

    invoke-direct {v14, v0, v2, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->readBatch(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[J[I)Ljava/util/Map;

    move-result-object v2

    .line 440
    if-nez v2, :cond_6

    const/4 v15, 0x0

    goto :goto_4

    :cond_6
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v2, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    .line 441
    :goto_4
    if-eqz v15, :cond_7

    array-length v14, v15

    if-ge v14, v9, :cond_8

    .line 442
    :cond_7
    invoke-virtual {v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v15

    .line 443
    :cond_8
    if-nez v2, :cond_9

    const/4 v2, 0x0

    goto :goto_5

    :cond_9
    const-wide/32 v7, 0x5000200

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 444
    :goto_5
    if-eqz v2, :cond_a

    array-length v7, v2

    const/16 v8, 0x200

    if-ge v7, v8, :cond_b

    goto :goto_6

    :cond_a
    const/16 v8, 0x200

    :goto_6
    const-wide/32 v1, 0x5000200

    invoke-virtual {v0, v1, v2, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    .line 445
    :cond_b
    if-eqz v15, :cond_16

    array-length v0, v15

    if-lt v0, v9, :cond_16

    if-eqz v2, :cond_16

    array-length v0, v2

    if-ge v0, v8, :cond_c

    goto/16 :goto_f

    .line 447
    :cond_c
    const/16 v0, 0x10

    new-array v1, v0, [I

    .line 448
    ushr-int/lit8 v7, v5, 0xc

    and-int/lit8 v7, v7, 0xf

    mul-int/lit8 v7, v7, 0x20

    .line 449
    const/4 v8, 0x1

    :goto_7
    if-ge v8, v0, :cond_d

    .line 450
    mul-int/lit8 v9, v8, 0x2

    add-int/2addr v9, v7

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v9

    .line 451
    and-int/lit8 v14, v9, 0x1f

    mul-int/lit16 v14, v14, 0xff

    div-int/lit8 v14, v14, 0x1f

    shl-int/2addr v14, v0

    const/high16 v21, -0x1000000

    or-int v14, v14, v21

    ushr-int/lit8 v21, v9, 0x5

    and-int/lit8 v0, v21, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v14

    ushr-int/lit8 v9, v9, 0xa

    and-int/lit8 v9, v9, 0x1f

    mul-int/lit16 v9, v9, 0xff

    div-int/lit8 v9, v9, 0x1f

    or-int/2addr v0, v9

    aput v0, v1, v8

    .line 449
    add-int/lit8 v8, v8, 0x1

    const/16 v0, 0x10

    goto :goto_7

    .line 455
    :cond_d
    and-int/lit16 v0, v3, 0x100

    if-nez v0, :cond_e

    and-int/lit16 v2, v4, 0x1000

    if-eqz v2, :cond_e

    const/16 v27, 0x1

    goto :goto_8

    :cond_e
    const/16 v27, 0x0

    .line 456
    :goto_8
    if-nez v0, :cond_f

    and-int/lit16 v0, v4, 0x2000

    if-eqz v0, :cond_f

    const/16 v28, 0x1

    goto :goto_9

    :cond_f
    const/16 v28, 0x0

    .line 457
    :goto_9
    sub-int v23, v12, v11

    const/4 v0, 0x0

    aget v24, v6, v0

    const/4 v0, 0x1

    aget v25, v6, v0

    move-object/from16 v22, v15

    move-object/from16 v26, v1

    invoke-static/range {v22 .. v28}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->decodePixels([BIII[IZZ)[I

    move-result-object v0

    .line 460
    nop

    .line 461
    array-length v2, v0

    const/4 v7, 0x0

    :goto_a
    if-ge v7, v2, :cond_11

    aget v8, v0, v7

    .line 462
    ushr-int/lit8 v8, v8, 0x18

    if-eqz v8, :cond_10

    .line 463
    nop

    .line 464
    const/4 v2, 0x1

    goto :goto_b

    .line 461
    :cond_10
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    :cond_11
    const/4 v2, 0x0

    .line 467
    :goto_b
    if-nez v2, :cond_12

    const/4 v0, 0x0

    return-object v0

    .line 468
    :cond_12
    const/4 v2, 0x0

    aget v7, v6, v2

    .line 469
    const/4 v2, 0x1

    aget v6, v6, v2

    .line 470
    if-ltz v13, :cond_15

    .line 471
    move-object/from16 v2, p2

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v6

    .line 472
    const/4 v7, 0x2

    add-int/lit8 v8, v10, 0x2

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v7

    .line 473
    sub-int v23, v20, v11

    and-int/lit16 v8, v6, 0x100

    if-nez v8, :cond_13

    and-int/lit16 v9, v7, 0x1000

    if-eqz v9, :cond_13

    const/16 v27, 0x1

    goto :goto_c

    :cond_13
    const/16 v27, 0x0

    :goto_c
    if-nez v8, :cond_14

    and-int/lit16 v8, v7, 0x2000

    if-eqz v8, :cond_14

    const/16 v28, 0x1

    goto :goto_d

    :cond_14
    const/16 v28, 0x0

    :goto_d
    const/16 v24, 0x20

    const/16 v25, 0x20

    move-object/from16 v22, v15

    move-object/from16 v26, v1

    invoke-static/range {v22 .. v28}, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;->decodePixels([BIII[IZZ)[I

    move-result-object v1

    .line 477
    and-int/lit16 v8, v4, 0x1ff

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenX(I)I

    move-result v8

    .line 478
    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenY(I)I

    move-result v3

    .line 479
    and-int/lit16 v7, v7, 0x1ff

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenX(I)I

    move-result v7

    .line 480
    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenY(I)I

    move-result v6

    .line 481
    const/4 v9, 0x2

    new-array v9, v9, [I

    .line 482
    sub-int/2addr v7, v8

    sub-int/2addr v6, v3

    invoke-static {v0, v1, v7, v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->composeSurfPixels([I[III[I)[I

    move-result-object v0

    .line 484
    const/4 v1, 0x0

    aget v7, v9, v1

    .line 485
    const/4 v1, 0x1

    aget v6, v9, v1

    goto :goto_e

    .line 470
    :cond_15
    move-object/from16 v2, p2

    .line 487
    :goto_e
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v7, v6, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 488
    const v1, 0xfe00

    and-int/2addr v1, v4

    const/16 v3, 0x10

    shl-int/2addr v1, v3

    xor-int/2addr v1, v5

    const/4 v3, 0x1

    add-int/lit8 v3, v19, 0x1

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xc0

    shl-int/lit8 v2, v2, 0x8

    xor-int/2addr v1, v2

    .line 489
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;

    invoke-direct {v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameResult;-><init>(Landroid/graphics/Bitmap;I)V

    return-object v2

    .line 446
    :cond_16
    :goto_f
    const/4 v0, 0x0

    return-object v0
.end method

.method private static dimensions(II)[I
    .locals 5

    .line 608
    ushr-int/lit8 p0, p0, 0xe

    and-int/lit8 p0, p0, 0x3

    .line 609
    ushr-int/lit8 p1, p1, 0xe

    and-int/lit8 p1, p1, 0x3

    .line 610
    const/16 v0, 0x8

    if-nez p0, :cond_0

    .line 611
    shl-int p0, v0, p1

    .line 612
    filled-new-array {p0, p0}, [I

    move-result-object p0

    return-object p0

    .line 614
    :cond_0
    const/4 v1, 0x1

    const/16 v2, 0x40

    const/16 v3, 0x10

    const/16 v4, 0x20

    if-ne p0, v1, :cond_1

    .line 615
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object p0

    .line 616
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object v0

    .line 617
    aget p0, p0, p1

    aget p1, v0, p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 619
    :cond_1
    const/4 v1, 0x2

    if-ne p0, v1, :cond_2

    .line 620
    filled-new-array {v0, v0, v3, v4}, [I

    move-result-object p0

    .line 621
    filled-new-array {v3, v4, v4, v2}, [I

    move-result-object v0

    .line 622
    aget p0, p0, p1

    aget p1, v0, p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 624
    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private enqueueFrame(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;)V
    .locals 1

    .line 308
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    .line 309
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorkerRunning:Z

    if-eqz p1, :cond_0

    return-void

    .line 310
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorker:Ljava/util/concurrent/ExecutorService;

    if-nez p1, :cond_1

    .line 311
    new-instance p1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 312
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorker:Ljava/util/concurrent/ExecutorService;

    .line 318
    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorkerRunning:Z

    .line 320
    :try_start_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 323
    goto :goto_0

    .line 321
    :catch_0
    move-exception p1

    .line 322
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorkerRunning:Z

    .line 324
    :goto_0
    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 628
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static hasConflictingSlot(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)Z"
        }
    .end annotation

    .line 383
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v0

    .line 384
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 385
    if-eqz v1, :cond_0

    if-eq v1, p0, :cond_0

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v2

    if-nez v2, :cond_0

    .line 386
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v3

    if-eq v2, v3, :cond_0

    .line 387
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v1

    if-ne v1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 388
    :cond_0
    goto :goto_0

    .line 389
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$enqueueFrame$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 313
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "tre-native-frames"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 314
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 315
    return-object v0
.end method

.method private static player(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;"
        }
    .end annotation

    .line 602
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 603
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 604
    :cond_2
    return-object v0
.end method

.method private playerSlot([BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)I
    .locals 13

    .line 493
    nop

    .line 494
    nop

    .line 495
    const/4 v0, -0x1

    if-nez p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result p2

    .line 496
    :goto_0
    const/4 v1, 0x0

    const v2, 0x7fffffff

    move v4, v0

    move v3, v1

    :goto_1
    const/16 v5, 0x80

    const/4 v6, 0x1

    if-ge v3, v5, :cond_c

    .line 497
    mul-int/lit8 v5, v3, 0x8

    .line 498
    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v7

    .line 499
    add-int/lit8 v8, v5, 0x2

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v8

    .line 500
    add-int/lit8 v5, v5, 0x4

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v5

    .line 501
    and-int/lit16 v9, v7, 0x100

    if-nez v9, :cond_1

    and-int/lit16 v9, v7, 0x200

    if-eqz v9, :cond_1

    goto/16 :goto_3

    .line 502
    :cond_1
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->dimensions(II)[I

    move-result-object v9

    .line 507
    if-eqz v9, :cond_b

    aget v10, v9, v1

    const/16 v11, 0x10

    const/16 v12, 0x20

    if-ne v10, v11, :cond_2

    aget v10, v9, v6

    if-eq v10, v12, :cond_3

    :cond_2
    aget v10, v9, v1

    if-ne v10, v12, :cond_b

    aget v10, v9, v6

    if-ne v10, v12, :cond_b

    and-int/lit16 v10, v5, 0x3ff

    if-nez v10, :cond_b

    .line 509
    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->surfCompanionSlot([BI)I

    move-result v10

    if-gez v10, :cond_3

    goto/16 :goto_3

    .line 510
    :cond_3
    iget v10, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    if-gez v10, :cond_4

    and-int/lit16 v10, v5, 0x3ff

    if-eqz v10, :cond_4

    goto :goto_3

    .line 511
    :cond_4
    and-int/lit16 v8, v8, 0x1ff

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenX(I)I

    move-result v8

    .line 512
    and-int/lit16 v7, v7, 0xff

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenY(I)I

    move-result v7

    .line 513
    const/16 v10, -0x20

    if-lt v8, v10, :cond_b

    const/16 v10, 0xf0

    if-gt v8, v10, :cond_b

    const/16 v10, -0x40

    if-lt v7, v10, :cond_b

    const/16 v10, 0xa0

    if-le v7, v10, :cond_5

    goto :goto_3

    .line 514
    :cond_5
    aget v10, v9, v1

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v8, v10

    .line 515
    aget v6, v9, v6

    add-int/2addr v7, v6

    .line 516
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    sub-int/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v6

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    add-int/2addr v6, v7

    .line 517
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    if-ltz v7, :cond_8

    .line 518
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    if-ne v5, v7, :cond_6

    add-int/lit8 v6, v6, -0x18

    goto :goto_2

    .line 519
    :cond_6
    const v7, 0xfc00

    and-int/2addr v5, v7

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    and-int/2addr v7, v8

    if-ne v5, v7, :cond_7

    add-int/lit8 v6, v6, 0x8

    goto :goto_2

    .line 520
    :cond_7
    add-int/lit8 v6, v6, 0x50

    goto :goto_2

    .line 522
    :cond_8
    and-int/lit16 v5, v5, 0x3ff

    if-eqz v5, :cond_9

    add-int/lit8 v6, v6, 0x50

    .line 523
    :cond_9
    if-ne v3, p2, :cond_a

    add-int/lit8 v6, v6, -0x8

    .line 525
    :cond_a
    :goto_2
    if-ge v6, v2, :cond_b

    .line 526
    nop

    .line 527
    move v4, v3

    move v2, v6

    .line 496
    :cond_b
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 530
    :cond_c
    if-ltz v4, :cond_e

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    if-ltz p2, :cond_d

    const/16 p2, 0x28

    goto :goto_4

    :cond_d
    const/16 p2, 0x60

    :goto_4
    if-ge v2, p2, :cond_e

    .line 531
    mul-int/lit8 p2, v4, 0x8

    .line 532
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v0

    .line 533
    add-int/lit8 v2, p2, 0x2

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v2

    .line 534
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->dimensions(II)[I

    move-result-object v3

    .line 535
    and-int/lit16 v2, v2, 0x1ff

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenX(I)I

    move-result v2

    aget v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v2, v1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    .line 536
    and-int/lit16 v0, v0, 0xff

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenY(I)I

    move-result v0

    aget v1, v3, v6

    add-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    .line 537
    add-int/lit8 p2, p2, 0x4

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    .line 538
    return v4

    .line 540
    :cond_e
    return v0
.end method

.method private readBatch(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[J[I)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "[J[I)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .line 398
    const/4 v0, 0x0

    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 399
    :try_start_1
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->batchUnavailable:Z

    if-eqz v1, :cond_0

    monitor-exit p0

    return-object v0

    .line 400
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->batchMethod:Ljava/lang/reflect/Method;

    if-nez v1, :cond_1

    .line 401
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "readBatch"

    const-class v3, Ljava/util/List;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->batchMethod:Ljava/lang/reflect/Method;

    .line 402
    const-string v1, "kotlin.Pair"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/Object;

    const-class v3, Ljava/lang/Object;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pairConstructor:Ljava/lang/reflect/Constructor;

    .line 405
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->batchMethod:Ljava/lang/reflect/Method;

    .line 406
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pairConstructor:Ljava/lang/reflect/Constructor;

    .line 407
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 408
    :try_start_2
    new-instance v3, Ljava/util/ArrayList;

    array-length v4, p2

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 409
    const/4 v4, 0x0

    :goto_0
    array-length v5, p2

    if-ge v4, v5, :cond_2

    .line 410
    aget-wide v5, p2, v4

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aget v6, p3, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 409
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 411
    :cond_2
    const-wide/16 p2, 0x64

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {v3, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    .line 407
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 415
    :catch_0
    move-exception p1

    .line 416
    return-object v0

    .line 412
    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 413
    :goto_1
    monitor-enter p0

    const/4 p1, 0x1

    :try_start_5
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->batchUnavailable:Z

    monitor-exit p0

    .line 414
    return-object v0

    .line 413
    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1
.end method

.method private resetStationarySamples()V
    .locals 1

    .line 163
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollX:I

    .line 164
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollY:I

    .line 165
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenX:I

    .line 166
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenY:I

    .line 167
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastPlayerSlot:I

    .line 168
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileX:I

    .line 169
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileY:I

    .line 170
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->stationarySamples:I

    .line 171
    return-void
.end method

.method private settleIfStationary(IIII[BI)V
    .locals 9

    .line 175
    const/4 v0, 0x0

    invoke-static {p5, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x1ff

    .line 176
    const/4 v2, 0x2

    invoke-static {p5, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result p5

    and-int/lit16 p5, p5, 0x1ff

    .line 177
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollX:I

    const/4 v4, 0x1

    if-ne v1, v3, :cond_0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollY:I

    if-ne p5, v3, :cond_0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenX:I

    if-ne v3, v5, :cond_0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenY:I

    if-ne v3, v5, :cond_0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastPlayerSlot:I

    if-ne p6, v3, :cond_0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileX:I

    if-ne p3, v3, :cond_0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileY:I

    if-ne p4, v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v0

    .line 181
    :goto_0
    if-eqz v3, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->stationarySamples:I

    add-int/2addr v0, v4

    const/4 v3, 0x3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_1
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->stationarySamples:I

    .line 182
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollX:I

    .line 183
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScrollY:I

    .line 184
    iget p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenX:I

    .line 185
    iget p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastScreenY:I

    .line 186
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastPlayerSlot:I

    .line 187
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileX:I

    .line 188
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->lastTileY:I

    .line 189
    iget p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->stationarySamples:I

    if-lt p5, v2, :cond_2

    .line 190
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    const/high16 v8, 0x3e800000    # 0.25f

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-virtual/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->settleTowardTile(IIIIF)Z

    .line 191
    :cond_2
    return-void
.end method

.method private static signedScreenX(I)I
    .locals 1

    .line 598
    const/16 v0, 0x100

    if-le p0, v0, :cond_0

    add-int/lit16 p0, p0, -0x200

    :cond_0
    return p0
.end method

.method private static signedScreenY(I)I
    .locals 1

    .line 599
    const/16 v0, 0xa0

    if-le p0, v0, :cond_0

    add-int/lit16 p0, p0, -0x100

    :cond_0
    return p0
.end method

.method private static surfCompanionSlot([BI)I
    .locals 13

    .line 545
    const/4 v0, -0x1

    if-eqz p0, :cond_7

    array-length v1, p0

    const/16 v2, 0x400

    if-lt v1, v2, :cond_7

    if-ltz p1, :cond_7

    const/16 v1, 0x80

    if-lt p1, v1, :cond_0

    goto/16 :goto_3

    .line 547
    :cond_0
    mul-int/lit8 v2, p1, 0x8

    .line 548
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v3

    .line 549
    add-int/lit8 v4, v2, 0x2

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v4

    .line 550
    add-int/lit8 v2, v2, 0x4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v2

    .line 551
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->dimensions(II)[I

    move-result-object v5

    .line 552
    if-eqz v5, :cond_6

    const/4 v6, 0x0

    aget v7, v5, v6

    const/16 v8, 0x20

    if-ne v7, v8, :cond_6

    const/4 v7, 0x1

    aget v5, v5, v7

    if-ne v5, v8, :cond_6

    and-int/lit16 v5, v2, 0x3ff

    if-nez v5, :cond_6

    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_1

    goto/16 :goto_2

    .line 554
    :cond_1
    and-int/lit16 v4, v4, 0x1ff

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenX(I)I

    move-result v4

    .line 555
    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenY(I)I

    move-result v3

    .line 556
    add-int/2addr p1, v7

    :goto_0
    if-ge p1, v1, :cond_5

    .line 557
    mul-int/lit8 v5, p1, 0x8

    .line 558
    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v9

    .line 559
    add-int/lit8 v10, v5, 0x2

    invoke-static {p0, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v10

    .line 560
    add-int/lit8 v5, v5, 0x4

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->half([BI)I

    move-result v5

    .line 561
    and-int/lit16 v11, v9, 0x100

    if-nez v11, :cond_2

    and-int/lit16 v11, v9, 0x200

    if-eqz v11, :cond_2

    goto :goto_1

    .line 562
    :cond_2
    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->dimensions(II)[I

    move-result-object v11

    .line 563
    if-eqz v11, :cond_4

    aget v12, v11, v6

    if-ne v12, v8, :cond_4

    aget v11, v11, v7

    if-ne v11, v8, :cond_4

    and-int/lit16 v11, v9, 0x2000

    if-nez v11, :cond_4

    and-int/lit16 v11, v5, 0x3ff

    const/16 v12, 0x10

    if-ne v11, v12, :cond_4

    const v11, 0xfc00

    and-int/2addr v5, v11

    and-int/2addr v11, v2

    if-eq v5, v11, :cond_3

    .line 565
    goto :goto_1

    .line 566
    :cond_3
    and-int/lit16 v5, v10, 0x1ff

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenX(I)I

    move-result v5

    sub-int/2addr v5, v4

    .line 567
    and-int/lit16 v9, v9, 0xff

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->signedScreenY(I)I

    move-result v9

    sub-int/2addr v9, v3

    .line 568
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/4 v10, 0x2

    if-gt v5, v10, :cond_4

    const/4 v5, 0x6

    if-lt v9, v5, :cond_4

    const/16 v5, 0xa

    if-gt v9, v5, :cond_4

    return p1

    .line 556
    :cond_4
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 570
    :cond_5
    return v0

    .line 553
    :cond_6
    :goto_2
    return v0

    .line 546
    :cond_7
    :goto_3
    return v0
.end method

.method private suspendFieldMotion()V
    .locals 4

    .line 145
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    .line 146
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    .line 147
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->reset()V

    .line 148
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->resetStationarySamples()V

    .line 149
    const/4 v1, -0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    .line 150
    const/16 v2, 0x78

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    .line 151
    const/16 v2, 0x58

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    .line 152
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    .line 153
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    .line 154
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;

    .line 155
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    .line 156
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->activeSprites:Ljava/util/List;

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 158
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 159
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 160
    return-void
.end method

.method private updateNpcPositions([B[BLjava/util/List;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)V"
        }
    .end annotation

    .line 222
    move-object/from16 v0, p0

    if-nez p3, :cond_0

    .line 223
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 224
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 225
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 226
    return-void

    .line 228
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 229
    const/16 v2, 0x80

    new-array v3, v2, [I

    .line 230
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 231
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 232
    :cond_2
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v5

    .line 233
    if-ltz v5, :cond_3

    if-ge v5, v2, :cond_3

    aget v7, v3, v5

    add-int/2addr v7, v6

    aput v7, v3, v5

    .line 234
    :cond_3
    goto :goto_0

    .line 235
    :cond_4
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v7, 0x0

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 236
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v8

    if-nez v8, :cond_5

    .line 237
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v8

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v8, v9, :cond_5

    .line 238
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v8

    if-gtz v8, :cond_6

    goto :goto_1

    .line 239
    :cond_6
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v12

    .line 240
    if-ltz v12, :cond_5

    if-ge v12, v2, :cond_5

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    if-eq v12, v8, :cond_5

    aget v8, v3, v12

    if-ne v8, v6, :cond_5

    .line 242
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_1

    .line 243
    :cond_7
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    if-nez v8, :cond_8

    goto :goto_1

    .line 244
    :cond_8
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;

    .line 245
    if-nez v8, :cond_9

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;-><init>()V

    .line 246
    :cond_9
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    iget v14, v9, Landroid/graphics/PointF;->x:F

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    iget v15, v9, Landroid/graphics/PointF;->y:F

    .line 247
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v16

    .line 248
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v17

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v18

    .line 246
    move-object v9, v8

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    invoke-virtual/range {v9 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->updateIfPlausible([B[BIIFFIII)[F

    move-result-object v9

    .line 249
    if-nez v9, :cond_a

    goto/16 :goto_1

    .line 250
    :cond_a
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Landroid/graphics/PointF;

    aget v12, v9, v7

    aget v9, v9, v6

    invoke-direct {v11, v12, v9}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-interface {v8, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 254
    goto/16 :goto_1

    .line 257
    :cond_b
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 258
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v4

    if-nez v4, :cond_c

    .line 259
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v4

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v4, v5, :cond_c

    .line 260
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v4

    if-lez v4, :cond_c

    .line 261
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_2

    .line 262
    :cond_d
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v4

    .line 263
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;

    .line 264
    if-eqz v5, :cond_c

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 265
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v6

    .line 266
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v8

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v9

    .line 265
    invoke-virtual {v5, v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->matchesRaw(III)Z

    move-result v6

    if-nez v6, :cond_e

    .line 266
    goto :goto_2

    .line 267
    :cond_e
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v6

    .line 268
    if-ltz v6, :cond_f

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v8

    .line 269
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v9

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v3

    .line 268
    invoke-virtual {v5, v6, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->matches(IIII)Z

    move-result v3

    if-nez v3, :cond_f

    .line 269
    goto :goto_2

    .line 270
    :cond_f
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 271
    const/4 v5, 0x2

    if-lt v3, v5, :cond_10

    goto/16 :goto_2

    .line 272
    :cond_10
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 274
    goto/16 :goto_2

    .line 275
    :cond_11
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 276
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 277
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 278
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    goto :goto_3

    .line 279
    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 280
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    goto :goto_3

    .line 283
    :cond_13
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 4

    monitor-enter p0

    .line 69
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->closed:Z

    .line 70
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    .line 72
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->invalidationView:Ljava/lang/ref/WeakReference;

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorker:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->frameClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    :cond_1
    monitor-exit p0

    return-void

    .line 68
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized npcPosition(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/PointF;
    .locals 6

    monitor-enter p0

    .line 201
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    :try_start_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v1

    if-nez v1, :cond_6

    .line 202
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v1, v2, :cond_6

    .line 203
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->group:I

    if-ne v1, v2, :cond_6

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result p2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->number:I

    if-ne p2, v1, :cond_6

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 205
    :cond_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 206
    if-nez p2, :cond_1

    monitor-exit p0

    return-object v0

    .line 207
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v1

    .line 208
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v4

    .line 207
    invoke-virtual {p2, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->matches(IIII)Z

    move-result v1

    .line 209
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLiveOamSlot()I

    move-result v2

    const/4 v3, 0x0

    if-gez v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    .line 210
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_2

    .line 211
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I

    move-result v2

    .line 212
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v4

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v5

    .line 211
    invoke-virtual {p2, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNpcMotion$Tracker;->matchesRaw(III)Z

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    nop

    .line 213
    :goto_0
    if-nez v1, :cond_3

    if-nez v3, :cond_3

    monitor-exit p0

    return-object v0

    .line 214
    :cond_3
    :try_start_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/PointF;

    .line 215
    if-eqz p2, :cond_5

    iget v1, p2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_5

    iget v1, p2, Landroid/graphics/PointF;->y:F

    .line 216
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_4

    goto :goto_1

    .line 217
    :cond_4
    new-instance p1, Landroid/graphics/PointF;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-direct {p1, v0, p2}, Landroid/graphics/PointF;-><init>(FF)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 216
    :cond_5
    :goto_1
    monitor-exit p0

    return-object v0

    .line 200
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 204
    :cond_6
    :goto_2
    monitor-exit p0

    return-object v0
.end method

.method public declared-synchronized playerFrame(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Landroid/graphics/Bitmap;
    .locals 2

    monitor-enter p0

    .line 196
    if-eqz p1, :cond_0

    .line 195
    :try_start_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->group:I

    if-ne v0, v1, :cond_0

    .line 196
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result p1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->number:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 194
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 196
    :cond_0
    const/4 p1, 0x0

    .line 195
    :goto_0
    monitor-exit p0

    return-object p1
.end method

.method public declared-synchronized setInvalidationView(Landroid/view/View;)V
    .locals 1

    monitor-enter p0

    .line 65
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->invalidationView:Ljava/lang/ref/WeakReference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit p0

    return-void

    .line 64
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized update(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/List;)Landroid/graphics/PointF;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)",
            "Landroid/graphics/PointF;"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p3

    monitor-enter p0

    .line 79
    :try_start_0
    iget-boolean v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->closed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_11

    if-eqz v0, :cond_11

    if-nez p2, :cond_0

    goto/16 :goto_5

    .line 80
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v7

    .line 81
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v6

    .line 82
    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->group:I

    if-ne v7, v1, :cond_1

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->number:I

    if-eq v6, v1, :cond_2

    .line 83
    :cond_1
    iget-wide v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    const-wide/16 v10, 0x1

    add-long/2addr v3, v10

    iput-wide v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    .line 84
    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->pendingFrame:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    .line 85
    iput v7, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->group:I

    .line 86
    iput v6, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->number:I

    .line 87
    const/4 v1, -0x1

    iput v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerAttribute:I

    .line 88
    const/16 v3, 0x78

    iput v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenX:I

    .line 89
    const/16 v3, 0x58

    iput v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->screenY:I

    .line 90
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->resetStationarySamples()V

    .line 91
    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    .line 92
    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->activeSprites:Ljava/util/List;

    .line 93
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcTrackers:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 94
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcPositions:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 95
    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->npcMisses:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 96
    iput v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    .line 97
    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    .line 98
    iput-object v2, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerFrame:Landroid/graphics/Bitmap;

    .line 100
    :cond_2
    const/4 v1, 0x3

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/4 v3, 0x1

    const/16 v4, 0x400

    const/4 v5, 0x4

    filled-new-array {v5, v4, v3}, [I

    move-result-object v10

    invoke-direct {v8, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->readBatch(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[J[I)Ljava/util/Map;

    move-result-object v1

    .line 102
    const-wide/32 v10, 0x3003719

    if-nez v1, :cond_3

    move-object v12, v2

    goto :goto_0

    :cond_3
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    .line 103
    :goto_0
    if-eqz v12, :cond_4

    array-length v13, v12

    if-nez v13, :cond_5

    .line 104
    :cond_4
    invoke-virtual {v0, v10, v11, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v12

    .line 105
    :cond_5
    if-eqz v12, :cond_6

    array-length v3, v12

    if-lez v3, :cond_6

    const/4 v3, 0x0

    aget-byte v3, v12, v3

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_6

    .line 106
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->suspendFieldMotion()V

    .line 107
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 109
    :cond_6
    const-wide/32 v10, 0x4000014

    if-nez v1, :cond_7

    move-object v3, v2

    goto :goto_1

    :cond_7
    :try_start_1
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 110
    :goto_1
    const-wide/32 v12, 0x7000000

    if-nez v1, :cond_8

    move-object v1, v2

    goto :goto_2

    :cond_8
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 111
    :goto_2
    if-eqz v3, :cond_9

    array-length v14, v3

    if-ge v14, v5, :cond_a

    :cond_9
    invoke-virtual {v0, v10, v11, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 112
    :cond_a
    if-eqz v1, :cond_b

    array-length v10, v1

    if-ge v10, v4, :cond_c

    :cond_b
    invoke-virtual {v0, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    :cond_c
    move-object v0, v1

    .line 113
    if-eqz v3, :cond_10

    array-length v1, v3

    if-lt v1, v5, :cond_10

    if-eqz v0, :cond_10

    array-length v1, v0

    if-ge v1, v4, :cond_d

    goto/16 :goto_4

    .line 114
    :cond_d
    invoke-static/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->player(Ljava/util/List;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v5

    .line 115
    invoke-direct {v8, v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->playerSlot([BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)I

    move-result v4

    .line 118
    if-gez v4, :cond_e

    .line 119
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->suspendFieldMotion()V

    .line 120
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 122
    :cond_e
    nop

    .line 123
    if-eqz v5, :cond_f

    if-ltz v4, :cond_f

    .line 124
    :try_start_2
    invoke-virtual {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V

    .line 125
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 126
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    move/from16 v18, v1

    goto :goto_3

    .line 128
    :cond_f
    const/16 v1, 0x20

    move/from16 v18, v1

    :goto_3
    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v13

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v14

    const/16 v19, 0x1

    move v11, v7

    move v12, v6

    move-object v15, v0

    move-object/from16 v16, v3

    move/from16 v17, v4

    invoke-virtual/range {v10 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->update(IIII[B[BIIZ)V

    .line 130
    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    .line 131
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v13

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v14

    .line 130
    const/high16 v15, 0x40400000    # 3.0f

    move v11, v7

    move v12, v6

    invoke-virtual/range {v10 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->reanchorIfDistant(IIIIF)Z

    .line 132
    nop

    .line 133
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v11

    .line 132
    move-object/from16 v1, p0

    move v2, v7

    move-object v12, v3

    move v3, v6

    move v13, v4

    move v4, v10

    move-object v14, v5

    move v5, v11

    move v10, v6

    move-object v6, v12

    move v11, v7

    move v7, v13

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->settleIfStationary(IIII[BI)V

    .line 134
    iput v13, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerSlot:I

    .line 135
    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->oamFrame:[B

    .line 136
    iput-object v9, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->activeSprites:Ljava/util/List;

    .line 137
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->motion:Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;

    invoke-virtual {v1, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/EclatNativeMotion;->getPosition(II)Landroid/graphics/PointF;

    move-result-object v1

    iput-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;

    .line 138
    invoke-direct {v8, v0, v12, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->updateNpcPositions([B[BLjava/util/List;)V

    .line 139
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;

    iget-wide v10, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->fieldGeneration:J

    .line 140
    invoke-direct {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->changedNpcFrames(Ljava/util/List;)Ljava/util/List;

    move-result-object v15

    move-object v9, v1

    move-object v12, v0

    invoke-direct/range {v9 .. v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;-><init>(J[BILcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Ljava/util/List;)V

    .line 139
    invoke-direct {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->enqueueFrame(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;)V

    .line 141
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;->livePlayerPosition:Landroid/graphics/PointF;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 113
    :cond_10
    :goto_4
    monitor-exit p0

    return-object v2

    .line 79
    :cond_11
    :goto_5
    monitor-exit p0

    return-object v2

    .line 78
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :array_0
    .array-data 8
        0x4000014
        0x7000000
        0x3003719
    .end array-data
.end method
