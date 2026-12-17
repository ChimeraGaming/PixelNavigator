.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;
.super Ljava/lang/Object;
.source "TreJohtoLiveFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Stream"
.end annotation


# instance fields
.field private final generation:Ljava/util/concurrent/atomic/AtomicLong;

.field private final inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final main:Landroid/os/Handler;

.field private final worker:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .locals 2

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->main:Landroid/os/Handler;

    .line 267
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 268
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    .line 271
    if-eqz p1, :cond_0

    .line 272
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->worker:Ljava/util/concurrent/Executor;

    .line 273
    return-void

    .line 271
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Worker required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$request$0(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V
    .locals 0

    .line 278
    if-eqz p3, :cond_0

    invoke-interface {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;->onFrame(Landroid/graphics/Bitmap;)V

    .line 279
    :cond_0
    return-void
.end method


# virtual methods
.method public cancelPending()V
    .locals 1

    .line 321
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void
.end method

.method synthetic lambda$requestDetailed$1$com-chimeragaming-pixelnavigator-ui-TreJohtoLiveFrame$Stream(JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 309
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-nez p1, :cond_0

    .line 310
    invoke-interface/range {p3 .. p8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;->onFrame(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V

    goto :goto_0

    .line 311
    :cond_0
    if-eqz p6, :cond_1

    invoke-virtual {p6}, Landroid/graphics/Bitmap;->recycle()V

    .line 312
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$requestDetailed$2$com-chimeragaming-pixelnavigator-ui-TreJohtoLiveFrame$Stream(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)V
    .locals 19

    .line 287
    nop

    .line 288
    nop

    .line 289
    nop

    .line 290
    nop

    .line 292
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v4

    .line 293
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3

    .line 294
    :try_start_1
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v7
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 295
    cmp-long v0, v4, v2

    if-eqz v0, :cond_1

    cmp-long v0, v4, v7

    if-nez v0, :cond_1

    .line 296
    nop

    .line 297
    :try_start_2
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 298
    if-eqz v2, :cond_0

    .line 299
    :try_start_3
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0xf0

    const/16 v4, 0xa0

    invoke-static {v2, v3, v4, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v1, v2

    move-wide v2, v7

    goto :goto_0

    .line 302
    :catch_0
    move-exception v0

    goto :goto_2

    .line 298
    :cond_0
    move-object v0, v1

    move-object v1, v2

    move-wide v2, v7

    goto :goto_0

    .line 302
    :catch_1
    move-exception v0

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_0
    move-object/from16 v16, v0

    move-object v15, v1

    move-wide/from16 v17, v2

    move-object v14, v6

    goto :goto_3

    :catch_2
    move-exception v0

    move-wide v7, v2

    :goto_1
    move-object v2, v1

    goto :goto_2

    :catch_3
    move-exception v0

    move-object v6, v1

    move-wide v7, v2

    move-object v2, v6

    :goto_2
    move-object/from16 v16, v1

    move-object v15, v2

    move-object v14, v6

    move-wide/from16 v17, v7

    .line 303
    :goto_3
    nop

    .line 304
    nop

    .line 305
    nop

    .line 306
    nop

    .line 307
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->main:Landroid/os/Handler;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;

    move-object v9, v2

    move-object/from16 v10, p0

    move-wide/from16 v11, p2

    move-object/from16 v13, p4

    invoke-direct/range {v9 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;[ILandroid/graphics/Bitmap;J)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 313
    return-void
.end method

.method public request(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;)Z
    .locals 1

    .line 276
    if-nez p2, :cond_0

    const/4 p1, 0x0

    return p1

    .line 277
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Callback;)V

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->requestDetailed(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)Z

    move-result p1

    return p1
.end method

.method public requestDetailed(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)Z
    .locals 10

    .line 283
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->generation:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    .line 286
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->worker:Ljava/util/concurrent/Executor;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;

    move-object v3, v9

    move-object v4, p0

    move-object v5, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JLcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$DetailedCallback;)V

    invoke-interface {v1, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 317
    nop

    .line 318
    return v2

    .line 314
    :catch_0
    move-exception p1

    .line 315
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Stream;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 316
    throw p1

    .line 283
    :cond_1
    :goto_0
    return v0
.end method
