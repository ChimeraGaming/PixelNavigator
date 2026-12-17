.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;
.super Ljava/lang/Object;
.source "GoldenSunWorldState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;
    }
.end annotation


# instance fields
.field private final client:Ljava/lang/Object;

.field private lastActor:J

.field private lastField:J

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final read:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->client:Ljava/lang/Object;

    .line 20
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->pair:Ljava/lang/reflect/Constructor;

    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->read:Ljava/lang/reflect/Method;

    .line 22
    return-void
.end method

.method private batch(Ljava/util/List;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->client:Ljava/lang/Object;

    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method private static bytes(Ljava/util/Map;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 30
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 31
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sub-long v1, p1, v1

    long-to-int v1, v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 32
    if-eqz v0, :cond_0

    if-ltz v1, :cond_0

    array-length v2, v0

    sub-int/2addr v2, p3

    if-gt v1, v2, :cond_0

    add-int/2addr p3, v1

    invoke-static {v0, v1, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    .line 33
    :cond_0
    goto :goto_0

    .line 34
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private request(Ljava/util/List;JI)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;JI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    return-void
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;
    .locals 21

    .line 38
    move-object/from16 v1, p0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    const/16 v3, 0x1e

    const-wide/32 v4, 0x80000a0

    invoke-direct {v1, v0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 40
    const-wide/32 v6, 0x2000400

    const/4 v8, 0x4

    invoke-direct {v1, v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 41
    const/4 v9, 0x1

    const-wide/32 v10, 0x2000060

    invoke-direct {v1, v0, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 42
    const/16 v12, 0x80

    const-wide/32 v13, 0x3001e50

    invoke-direct {v1, v0, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 43
    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastActor:J

    const-wide/16 v9, 0x0

    cmp-long v11, v12, v9

    const-wide/16 v12, 0x8

    const/16 v14, 0xc

    if-eqz v11, :cond_0

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastActor:J

    add-long/2addr v9, v12

    invoke-direct {v1, v0, v9, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 44
    :cond_0
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v9

    .line 45
    invoke-static {v9, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    invoke-static {v9, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 46
    const/4 v5, 0x1

    const-wide/32 v6, 0x2000060

    invoke-static {v9, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v5

    const/16 v6, 0x80

    const-wide/32 v10, 0x3001e50

    invoke-static {v9, v10, v11, v6}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 47
    if-eqz v3, :cond_c

    if-eqz v4, :cond_c

    if-eqz v5, :cond_c

    if-eqz v6, :cond_c

    new-instance v7, Ljava/lang/String;

    sget-object v10, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v11, 0x0

    const/16 v15, 0x10

    invoke-direct {v7, v3, v11, v15, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v10, "Golden_Sun_AAGSE"

    .line 48
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    const/16 v7, 0x12

    aget-byte v7, v3, v7

    and-int/lit16 v7, v7, 0xff

    const/16 v10, 0x96

    if-ne v7, v10, :cond_c

    const/16 v7, 0x1c

    aget-byte v3, v3, v7

    if-nez v3, :cond_c

    .line 50
    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->half([BI)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_c

    aget-byte v3, v5, v11

    const/16 v4, 0x8

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    goto/16 :goto_5

    .line 53
    :cond_1
    const/16 v3, 0x6c

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v3

    int-to-long v5, v3

    const-wide v15, 0xffffffffL

    and-long/2addr v5, v15

    .line 54
    const-wide/32 v17, 0x2000000

    cmp-long v3, v5, v17

    if-ltz v3, :cond_b

    const-wide/32 v19, 0x203fe00

    cmp-long v3, v5, v19

    if-lez v3, :cond_2

    goto/16 :goto_4

    .line 55
    :cond_2
    nop

    .line 56
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastField:J

    cmp-long v2, v5, v2

    if-nez v2, :cond_3

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastActor:J

    const-wide/16 v19, 0x0

    cmp-long v2, v2, v19

    if-eqz v2, :cond_3

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastActor:J

    add-long/2addr v2, v12

    invoke-static {v9, v2, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    goto :goto_0

    .line 57
    :cond_3
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_8

    .line 58
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/16 v2, 0x14

    add-long/2addr v2, v5

    invoke-direct {v1, v0, v2, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 59
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v9

    invoke-static {v9, v2, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    .line 60
    if-nez v2, :cond_4

    const/4 v2, 0x0

    return-object v2

    .line 61
    :cond_4
    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v15

    .line 62
    cmp-long v9, v2, v17

    if-ltz v9, :cond_7

    const-wide/32 v9, 0x203ff80

    cmp-long v9, v2, v9

    if-lez v9, :cond_5

    goto :goto_1

    .line 63
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->clear()V

    add-long/2addr v12, v2

    invoke-direct {v1, v0, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->request(Ljava/util/List;JI)V

    .line 64
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 65
    if-nez v0, :cond_6

    const/4 v2, 0x0

    return-object v2

    .line 66
    :cond_6
    iput-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastField:J

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastActor:J

    move-object v2, v0

    goto :goto_2

    .line 62
    :cond_7
    :goto_1
    const/4 v2, 0x0

    return-object v2

    .line 68
    :cond_8
    :goto_2
    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x48000000    # 131072.0f

    div-float/2addr v0, v3

    .line 69
    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v4

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;->integer([BI)I

    move-result v2

    sub-int/2addr v4, v2

    int-to-float v2, v4

    div-float/2addr v2, v3

    .line 70
    const/4 v3, 0x0

    cmpg-float v4, v0, v3

    if-ltz v4, :cond_a

    const/high16 v4, 0x45800000    # 4096.0f

    cmpl-float v5, v0, v4

    if-gez v5, :cond_a

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_a

    cmpl-float v3, v2, v4

    if-ltz v3, :cond_9

    goto :goto_3

    .line 71
    :cond_9
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;

    invoke-direct {v3, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState$Snapshot;-><init>(FF)V

    return-object v3

    .line 70
    :cond_a
    :goto_3
    const/4 v2, 0x0

    return-object v2

    .line 54
    :cond_b
    :goto_4
    const/4 v2, 0x0

    return-object v2

    .line 51
    :cond_c
    :goto_5
    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastField:J

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunWorldState;->lastActor:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 72
    :catch_0
    move-exception v0

    const/4 v2, 0x0

    return-object v2
.end method
