.class final Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;
.super Ljava/lang/Object;
.source "MonomythNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final batch:Ljava/lang/reflect/Method;

.field final client:Ljava/lang/Object;

.field drawRevision:J

.field lastSample:J

.field final location:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field maxInterval:J

.field maxNanos:J

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field revision:J

.field volatile sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

.field samples:J

.field saveAddress:J

.field final scene:Ljava/lang/Object;

.field signature:I

.field totalInterval:J

.field totalNanos:J


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    const-string v0, "locationClient"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->client:Ljava/lang/Object;

    const-string v0, "sceneReader"

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->scene:Ljava/lang/Object;

    .line 86
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->client:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "read"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->read:Ljava/lang/reflect/Method;

    .line 87
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->client:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->batch:Ljava/lang/reflect/Method;

    .line 88
    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    .line 89
    const-string p1, "com.chimeragaming.pixelnavigator.games.pokemonclover.CloverLocation"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v4, Ljava/lang/Integer;

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->location:Ljava/lang/reflect/Constructor;

    .line 90
    return-void
.end method


# virtual methods
.method declared-synchronized diagnostics()Ljava/lang/String;
    .locals 10

    monitor-enter p0

    .line 145
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "samples="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " batchMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const-wide/16 v2, 0x0

    const-wide v4, 0x412e848000000000L    # 1000000.0

    if-nez v1, :cond_0

    move-wide v6, v2

    goto :goto_0

    :cond_0
    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->totalNanos:J

    iget-wide v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    div-long/2addr v6, v8

    long-to-double v6, v6

    div-double/2addr v6, v4

    :goto_0
    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " maxBatchMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->maxNanos:J

    long-to-double v6, v6

    div-double/2addr v6, v4

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " intervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    const-wide/16 v8, 0x2

    cmp-long v1, v6, v8

    if-gez v1, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->totalInterval:J

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    const-wide/16 v8, 0x1

    sub-long/2addr v6, v8

    div-long/2addr v1, v6

    long-to-double v1, v1

    div-double v2, v1, v4

    :goto_1
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " maxIntervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->maxInterval:J

    long-to-double v1, v1

    div-double/2addr v1, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 145
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method exact(Ljava/util/Map;JI)[B
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p4, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete native motion snapshot"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method declared-synchronized publish(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;I)V
    .locals 4

    monitor-enter p0

    .line 138
    nop

    .line 139
    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;->actors:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 140
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/lit8 v1, v1, 0x1f

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->graphics:I

    mul-int/lit8 v3, v3, 0x11

    add-int/2addr v1, v3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->x:F

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0x7

    add-int/2addr v1, v3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->y:F

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0xb

    add-int/2addr v1, v3

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->priority:I

    mul-int/lit8 v3, v3, 0xd

    add-int/2addr v1, v3

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr p2, v1

    .line 141
    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    if-nez v0, :cond_1

    if-nez p1, :cond_3

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_3

    :cond_2
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->signature:I

    if-eq v0, p2, :cond_4

    :cond_3
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->signature:I

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->revision:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->revision:J

    .line 143
    :cond_4
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    monitor-exit p0

    return-void

    .line 137
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method read(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 95
    move-object/from16 v1, p0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 96
    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$000(J)Z

    move-result v0

    const-wide/32 v4, 0x3001240

    .line 98
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 96
    const/4 v7, 0x0

    const/4 v8, 0x4

    .line 98
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 96
    const/4 v10, 0x0

    if-nez v0, :cond_2

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->read:Ljava/lang/reflect/Method;

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->client:Ljava/lang/Object;

    filled-new-array {v6, v9}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v0, v11, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_1

    array-length v11, v0

    if-eq v11, v8, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$100([BI)J

    move-result-wide v11

    iput-wide v11, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$000(J)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    :goto_0
    return-object v10

    .line 97
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    const/4 v11, 0x6

    invoke-direct {v0, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 98
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    filled-new-array {v6, v9}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v12, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v12, 0x2038210

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v14, 0x2b0

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v11, 0x20214d0

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v13, 0x1100

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v11, 0x5000200

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v15, 0x200

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v11}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v11, 0x2020601

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v9, v12}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->pair:Ljava/lang/reflect/Constructor;

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/16 v12, 0x38

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v11, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->batch:Ljava/lang/reflect/Method;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->client:Ljava/lang/Object;

    const-wide/16 v25, 0x78

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v0, v11}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6, v9, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 102
    if-nez v0, :cond_3

    return-object v10

    .line 103
    :cond_3
    invoke-virtual {v1, v0, v4, v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->exact(Ljava/util/Map;JI)[B

    move-result-object v4

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$100([BI)J

    move-result-wide v4

    .line 104
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    cmp-long v7, v4, v7

    if-eqz v7, :cond_4

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    return-object v10

    .line 105
    :cond_4
    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->saveAddress:J

    invoke-virtual {v1, v0, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->exact(Ljava/util/Map;JI)[B

    move-result-object v4

    const-wide/32 v7, 0x2038210

    invoke-virtual {v1, v0, v7, v8, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/32 v7, 0x20214d0

    invoke-virtual {v1, v0, v7, v8, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->exact(Ljava/util/Map;JI)[B

    move-result-object v7

    const-wide/32 v11, 0x5000200

    invoke-virtual {v1, v0, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->exact(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 106
    const/16 v11, 0x8

    aget-byte v12, v4, v11

    and-int/lit16 v12, v12, 0xff

    const/16 v13, 0x9

    aget-byte v13, v4, v13

    and-int/lit16 v13, v13, 0xff

    const/4 v9, 0x4

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v14

    const/4 v9, 0x6

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v15

    const/16 v9, 0x36

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$300([BI)I

    move-result v4

    .line 107
    const/16 v9, 0x22

    if-ge v12, v9, :cond_16

    if-ltz v14, :cond_16

    if-ltz v15, :cond_16

    const/16 v9, 0x7ff

    if-gt v14, v9, :cond_16

    if-gt v15, v9, :cond_16

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$100([BI)J

    move-result-wide v17

    const-wide/32 v19, 0x8000000

    cmp-long v9, v17, v19

    if-ltz v9, :cond_16

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$100([BI)J

    move-result-wide v17

    const-wide/32 v19, 0xa000000

    cmp-long v9, v17, v19

    if-ltz v9, :cond_5

    goto/16 :goto_6

    .line 108
    :cond_5
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->location:Ljava/lang/reflect/Constructor;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-wide/from16 v19, v2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-nez v4, :cond_6

    const/4 v3, 0x0

    goto :goto_1

    :cond_6
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :goto_1
    filled-new-array {v6, v11, v10, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 109
    const-wide/32 v3, 0x2020601

    const/4 v6, 0x1

    invoke-virtual {v1, v0, v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    const/4 v3, 0x0

    aget-byte v0, v0, v3

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->publish(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;I)V

    return-object v2

    .line 110
    :cond_7
    const/16 v0, 0x60

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$400([BI)I

    move-result v0

    const/16 v4, 0x64

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$400([BI)I

    move-result v4

    .line 111
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/16 v10, 0x10

    if-ge v6, v10, :cond_15

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-lt v6, v10, :cond_8

    move-object/from16 v16, v2

    goto/16 :goto_5

    .line 112
    :cond_8
    const/16 v6, 0x6a

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v6

    add-int/2addr v6, v0

    invoke-static {v0}, Ljava/lang/Integer;->signum(I)I

    move-result v0

    mul-int/2addr v0, v10

    sub-int/2addr v6, v0

    .line 113
    const/16 v0, 0x68

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v0

    add-int/2addr v0, v4

    invoke-static {v4}, Ljava/lang/Integer;->signum(I)I

    move-result v4

    mul-int/2addr v4, v10

    sub-int/2addr v0, v4

    .line 114
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 115
    const/4 v11, -0x1

    move/from16 v28, v11

    :goto_2
    if-ge v3, v10, :cond_12

    .line 116
    mul-int/lit8 v11, v3, 0x24

    add-int/lit8 v11, v11, 0x70

    .line 117
    aget-byte v16, v5, v11

    const/4 v9, 0x1

    and-int/lit8 v16, v16, 0x1

    if-eqz v16, :cond_10

    add-int/lit8 v16, v11, 0x1

    aget-byte v16, v5, v16

    and-int/lit8 v16, v16, 0x20

    if-nez v16, :cond_10

    add-int/lit8 v16, v11, 0x9

    aget-byte v9, v5, v16

    and-int/lit16 v9, v9, 0xff

    if-ne v9, v13, :cond_10

    add-int/lit8 v9, v11, 0xa

    aget-byte v9, v5, v9

    and-int/lit16 v9, v9, 0xff

    if-eq v9, v12, :cond_9

    move-object/from16 v16, v2

    move/from16 v31, v6

    move/from16 v29, v13

    move/from16 v30, v14

    const/4 v9, 0x1

    const/16 v17, 0x8

    move v14, v10

    goto/16 :goto_3

    .line 118
    :cond_9
    add-int/lit8 v9, v11, 0x4

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$300([BI)I

    move-result v9

    add-int/lit8 v16, v11, 0x23

    aget-byte v10, v5, v16

    and-int/lit16 v10, v10, 0xff

    move-object/from16 v16, v2

    const/16 v2, 0x250

    if-ge v9, v2, :cond_f

    const/16 v2, 0x40

    if-lt v10, v2, :cond_a

    move/from16 v31, v6

    move/from16 v29, v13

    move/from16 v30, v14

    const/4 v9, 0x1

    const/16 v14, 0x10

    const/16 v17, 0x8

    goto/16 :goto_3

    .line 119
    :cond_a
    mul-int/lit8 v10, v10, 0x44

    .line 120
    add-int/lit8 v2, v10, 0x3e

    aget-byte v2, v7, v2

    move/from16 v29, v13

    const/4 v13, 0x3

    and-int/2addr v2, v13

    if-ne v2, v13, :cond_e

    add-int/lit8 v2, v10, 0x2e

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v2

    if-eq v2, v3, :cond_b

    move/from16 v31, v6

    move/from16 v30, v14

    const/4 v9, 0x1

    const/16 v14, 0x10

    const/16 v17, 0x8

    goto/16 :goto_3

    .line 121
    :cond_b
    add-int/lit8 v2, v10, 0x29

    aget-byte v2, v7, v2

    .line 122
    add-int/lit8 v13, v14, -0x7

    int-to-float v13, v13

    move/from16 v30, v14

    add-int/lit8 v14, v10, 0x20

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v14

    const/16 v17, 0x8

    add-int/lit8 v14, v14, -0x8

    add-int/2addr v14, v6

    move/from16 v31, v6

    add-int/lit8 v6, v10, 0x24

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v6

    add-int/2addr v14, v6

    int-to-short v6, v14

    int-to-float v6, v6

    const/high16 v14, 0x41800000    # 16.0f

    div-float/2addr v6, v14

    add-float v23, v13, v6

    .line 123
    add-int/lit8 v6, v15, -0x7

    int-to-float v6, v6

    add-int/lit8 v13, v10, 0x22

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v13

    const/16 v14, 0x10

    sub-int/2addr v13, v14

    sub-int/2addr v13, v2

    add-int/2addr v13, v0

    add-int/lit8 v2, v10, 0x26

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v2

    add-int/2addr v13, v2

    int-to-short v2, v13

    int-to-float v2, v2

    const/high16 v13, 0x41800000    # 16.0f

    div-float/2addr v2, v13

    add-float v24, v6, v2

    .line 124
    add-int/lit8 v2, v11, 0x10

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v2

    add-int/lit8 v2, v2, -0x7

    add-int/lit8 v6, v11, 0x12

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$200([BI)I

    move-result v6

    add-int/lit8 v6, v6, -0x7

    .line 125
    int-to-float v2, v2

    sub-float v2, v23, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v13, 0x40800000    # 4.0f

    cmpl-float v2, v2, v13

    if-gtz v2, :cond_d

    int-to-float v2, v6

    sub-float v2, v24, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v6, 0x40800000    # 4.0f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_c

    const/4 v9, 0x1

    goto :goto_3

    .line 126
    :cond_c
    add-int/lit8 v2, v11, 0x8

    aget-byte v2, v5, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v6, v10, 0x4

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion;->access$300([BI)I

    move-result v6

    ushr-int/lit8 v6, v6, 0xa

    const/4 v13, 0x3

    and-int/lit8 v25, v6, 0x3

    .line 127
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->scene:Ljava/lang/Object;

    invoke-static {v6, v9, v7, v10, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->frame(Ljava/lang/Object;I[BI[B)Landroid/graphics/Bitmap;

    move-result-object v26

    .line 128
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;

    move-object/from16 v21, v10

    move/from16 v22, v9

    invoke-direct/range {v21 .. v26}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Actor;-><init>(IFFILandroid/graphics/Bitmap;)V

    invoke-interface {v4, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    add-int/lit8 v11, v11, 0x2

    aget-byte v6, v5, v11

    const/4 v9, 0x1

    and-int/2addr v6, v9

    if-eqz v6, :cond_11

    move/from16 v28, v2

    goto :goto_3

    .line 125
    :cond_d
    const/4 v9, 0x1

    goto :goto_3

    .line 120
    :cond_e
    move/from16 v31, v6

    move/from16 v30, v14

    const/4 v9, 0x1

    const/16 v14, 0x10

    const/16 v17, 0x8

    goto :goto_3

    .line 118
    :cond_f
    move/from16 v31, v6

    move/from16 v29, v13

    move/from16 v30, v14

    const/4 v9, 0x1

    const/16 v14, 0x10

    const/16 v17, 0x8

    goto :goto_3

    .line 117
    :cond_10
    move-object/from16 v16, v2

    move/from16 v31, v6

    move/from16 v29, v13

    move/from16 v30, v14

    const/4 v9, 0x1

    const/16 v17, 0x8

    move v14, v10

    .line 115
    :cond_11
    :goto_3
    add-int/lit8 v3, v3, 0x1

    move v10, v14

    move-object/from16 v2, v16

    move/from16 v13, v29

    move/from16 v14, v30

    move/from16 v6, v31

    goto/16 :goto_2

    .line 131
    :cond_12
    move-object/from16 v16, v2

    move/from16 v29, v13

    if-gez v28, :cond_13

    const/4 v10, 0x0

    goto :goto_4

    :cond_13
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v30

    move-object/from16 v25, v10

    move/from16 v26, v12

    move/from16 v27, v29

    move-object/from16 v29, v4

    invoke-direct/range {v25 .. v31}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;-><init>(IIILjava/util/Map;J)V

    .line 132
    :goto_4
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {v1, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->publish(Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;I)V

    .line 133
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long v4, v2, v19

    .line 134
    monitor-enter p0

    :try_start_0
    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->samples:J

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->totalNanos:J

    add-long/2addr v6, v4

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->totalNanos:J

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->maxNanos:J

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->maxNanos:J

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->lastSample:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_14

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->lastSample:J

    sub-long v4, v2, v4

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->totalInterval:J

    add-long/2addr v6, v4

    iput-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->totalInterval:J

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->maxInterval:J

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->maxInterval:J

    :cond_14
    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->lastSample:J

    monitor-exit p0

    .line 135
    return-object v16

    .line 134
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 111
    :cond_15
    move-object/from16 v16, v2

    :goto_5
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$State;->sample:Lcom/chimeragaming/pixelnavigator/ui/MonomythNativeMotion$Sample;

    return-object v16

    .line 107
    :cond_16
    :goto_6
    const/4 v0, 0x0

    return-object v0
.end method
