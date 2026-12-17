.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;
.super Ljava/lang/Object;
.source "PrecursorWorldTiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;
    }
.end annotation


# static fields
.field private static final DECODER:Ljava/util/concurrent/ExecutorService;

.field private static final MAX_SAMPLE:I = 0x10

.field private static final MEBIBYTE:I = 0x100000


# instance fields
.field private final attempted:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;",
            ">;"
        }
    .end annotation
.end field

.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private closed:Z

.field private volatile desired:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;",
            ">;"
        }
    .end annotation
.end field

.field private final failed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;",
            ">;"
        }
    .end annotation
.end field

.field private final loader:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;

.field private loading:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private final redraw:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->DECODER:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;)V
    .locals 2

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->main:Landroid/os/Handler;

    .line 62
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->attempted:Ljava/util/Set;

    .line 63
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->failed:Ljava/util/Set;

    .line 64
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    .line 69
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->redraw:Ljava/lang/Runnable;

    .line 70
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loader:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;

    .line 71
    const-class p2, Landroid/app/ActivityManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 72
    if-nez p1, :cond_0

    const/16 p1, 0x100

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/ActivityManager;->getMemoryClass()I

    move-result p1

    .line 73
    :goto_0
    div-int/lit8 p1, p1, 0x8

    const/16 p2, 0x10

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 p2, 0x30

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/high16 p2, 0x100000

    mul-int/2addr p1, p2

    .line 74
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$1;

    invoke-direct {p2, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;I)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    .line 79
    return-void
.end method

.method private complete(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;Z)V
    .locals 1

    .line 135
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loading:Ljava/util/concurrent/Future;

    .line 136
    if-eqz p2, :cond_2

    .line 137
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result p3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->maxSize()I

    move-result v0

    if-le p3, v0, :cond_0

    .line 138
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->failed:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 139
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 140
    :cond_0
    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->closed:Z

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 141
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    invoke-virtual {p3, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->redraw:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 144
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 146
    :cond_2
    if-eqz p3, :cond_3

    .line 147
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->failed:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 149
    :cond_3
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->attempted:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 151
    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loadNext()V

    .line 152
    return-void
.end method

.method private decode(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;)V
    .locals 6

    .line 118
    nop

    .line 119
    nop

    .line 120
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 122
    const/4 v0, 0x1

    :try_start_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loader:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->id:Ljava/lang/String;

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->sample:I

    invoke-interface {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;->load(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    if-nez v1, :cond_0

    move v2, v0

    .line 127
    :cond_0
    goto :goto_1

    .line 124
    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    goto :goto_0

    :catch_2
    move-exception v2

    .line 125
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not decode terrain tile "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PrecursorMap"

    invoke-static {v4, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    move v2, v0

    .line 129
    :cond_1
    :goto_1
    nop

    .line 130
    nop

    .line 131
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->main:Landroid/os/Handler;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 132
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)V
    .locals 1

    .line 27
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 28
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 29
    return-void
.end method

.method static synthetic lambda$static$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 26
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    const-string p0, "Precursor terrain tiles"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 30
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 31
    return-object v0
.end method

.method private loadNext()V
    .locals 3

    .line 108
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->closed:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loading:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    .line 110
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->attempted:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->failed:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    invoke-virtual {v2, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 111
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->attempted:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 112
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->DECODER:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loading:Ljava/util/concurrent/Future;

    .line 113
    nop

    .line 115
    :cond_3
    return-void

    .line 108
    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 155
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->closed:Z

    .line 156
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    .line 157
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loading:Ljava/util/concurrent/Future;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loading:Ljava/util/concurrent/Future;

    invoke-interface {v1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 158
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loading:Ljava/util/concurrent/Future;

    .line 159
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    .line 160
    return-void
.end method

.method get(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 82
    move v0, p2

    :goto_0
    if-lez v0, :cond_1

    const/16 v1, 0x10

    if-gt v0, v1, :cond_1

    .line 83
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    invoke-direct {v2, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 84
    if-eqz v1, :cond_0

    return-object v1

    .line 82
    :cond_0
    mul-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 86
    :cond_1
    div-int/lit8 p2, p2, 0x2

    if-lez p2, :cond_2

    .line 87
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->cache:Landroid/util/LruCache;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    invoke-direct {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 88
    if-eqz v0, :cond_1

    return-object v0

    .line 90
    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method synthetic lambda$decode$3$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldTiles(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;Z)V
    .locals 0

    .line 131
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->complete(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method synthetic lambda$loadNext$2$com-chimeragaming-pixelnavigator-games-jak-PrecursorWorldTiles(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;)V
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->decode(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;)V

    return-void
.end method

.method request(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 94
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 95
    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 96
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 97
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 98
    if-lez v2, :cond_1

    const/16 v3, 0x10

    if-gt v2, v3, :cond_1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 99
    :cond_1
    goto :goto_0

    .line 100
    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return-void

    .line 101
    :cond_3
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->desired:Ljava/util/Set;

    .line 103
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->attempted:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 104
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;->loadNext()V

    .line 105
    return-void
.end method
