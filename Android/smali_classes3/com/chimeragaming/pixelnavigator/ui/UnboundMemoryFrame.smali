.class public final Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;
.super Ljava/lang/Object;
.source "UnboundMemoryFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;
    }
.end annotation


# static fields
.field private static final CURRENT:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private static final SAVE_POINTER:J = 0x3005008L


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static begin(Ljava/lang/Object;)V
    .locals 16

    .line 60
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    .line 62
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    :try_start_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->client:Ljava/lang/Object;

    if-eq v3, v0, :cond_1

    .line 63
    :cond_0
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;-><init>(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 64
    :try_start_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, v3

    .line 66
    :cond_1
    :try_start_2
    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->active:Z

    .line 67
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 68
    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->misses:I

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->hits:I

    .line 69
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 70
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 71
    const-wide/32 v3, 0x3005000

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x20

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    const-wide/32 v3, 0x2036dfc

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x400

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    const-wide/32 v5, 0x202063c

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v5, 0x1100

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    const-wide/32 v5, 0x7000000

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    const-wide/32 v3, 0x5000200

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x200

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    const-wide/32 v5, 0x2024029

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    const-wide/32 v6, 0x2024284

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v6, 0x258

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    const-wide/32 v6, 0x203b174

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    const-wide/32 v3, 0x203b3a6

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->save:J

    const-wide/32 v6, 0x2000000

    cmp-long v3, v3, v6

    const/16 v4, 0x1000

    const-wide/32 v8, 0x2040000

    const-wide/16 v10, 0x1000

    if-ltz v3, :cond_2

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->save:J

    add-long/2addr v12, v10

    cmp-long v3, v12, v8

    if-gtz v3, :cond_2

    .line 81
    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->save:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v3, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :cond_2
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->fixed:Ljava/util/Map;

    .line 83
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->learned:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 84
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Long;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    invoke-interface {v0, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_1

    :cond_3
    move v12, v2

    :goto_1
    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 85
    :cond_4
    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->fetch(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    .line 86
    const/4 v0, 0x4

    const-wide/32 v12, 0x3005008

    invoke-static {v1, v12, v13, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->slice(Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;JI)[B

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->pointer([B)J

    move-result-wide v14

    .line 87
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->save:J

    cmp-long v2, v14, v2

    if-eqz v2, :cond_6

    cmp-long v2, v14, v6

    if-ltz v2, :cond_6

    add-long/2addr v10, v14

    cmp-long v2, v10, v8

    if-gtz v2, :cond_6

    .line 88
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 89
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->fetch(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 92
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->pointer([B)J

    move-result-wide v2

    cmp-long v2, v2, v14

    if-eqz v2, :cond_5

    .line 93
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 94
    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->save:J

    .line 95
    return-void

    .line 97
    :cond_5
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 99
    :cond_6
    iput-wide v14, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->save:J

    .line 100
    iput-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->active:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 104
    goto :goto_3

    .line 101
    :catch_0
    move-exception v0

    move-object v1, v3

    goto :goto_2

    :catch_1
    move-exception v0

    .line 102
    :goto_2
    if-eqz v1, :cond_7

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->active:Z

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 103
    :cond_7
    const-string v1, "UnboundMemoryFrame"

    const-string v2, "Unable to batch current game memory"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 105
    :goto_3
    return-void
.end method

.method public static end()V
    .locals 3

    .line 108
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    .line 109
    if-eqz v0, :cond_0

    .line 110
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->active:Z

    .line 111
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 112
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->learned:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 113
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->learned:Ljava/util/LinkedHashMap;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    .line 114
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 116
    :cond_0
    return-void
.end method

.method public static hits()I
    .locals 1

    .line 148
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->hits:I

    :goto_0
    return v0
.end method

.method static synthetic lambda$written$0(J[BLjava/util/Map$Entry;)Z
    .locals 4

    .line 145
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    array-length v2, v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    array-length p2, p2

    int-to-long v0, p2

    add-long/2addr p0, v0

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    cmp-long p0, p0, p2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static misses()I
    .locals 1

    .line 149
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->misses:I

    :goto_0
    return v0
.end method

.method private static pointer([B)J
    .locals 7

    .line 55
    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/4 v4, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x3

    aget-byte p0, p0, v4

    int-to-long v4, p0

    and-long/2addr v2, v4

    const/16 p0, 0x18

    shl-long/2addr v2, p0

    or-long/2addr v0, v2

    return-wide v0

    .line 55
    :cond_1
    :goto_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static read(Ljava/lang/Object;JI)[B
    .locals 11

    .line 120
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    .line 121
    if-eqz v0, :cond_6

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->active:Z

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->client:Ljava/lang/Object;

    if-eq v1, p0, :cond_0

    goto/16 :goto_4

    .line 122
    :cond_0
    invoke-static {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->slice(Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;JI)[B

    move-result-object p0

    .line 123
    nop

    .line 124
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->fixed:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 125
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v5, p1, v5

    if-ltz v5, :cond_1

    int-to-long v5, p3

    add-long/2addr v5, p1

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v9, v2

    add-long/2addr v7, v9

    cmp-long v2, v5, v7

    if-gtz v2, :cond_1

    .line 126
    nop

    .line 127
    move v1, v4

    goto :goto_1

    .line 129
    :cond_1
    goto :goto_0

    .line 124
    :cond_2
    move v1, v3

    .line 130
    :goto_1
    if-nez v1, :cond_4

    if-lez p3, :cond_4

    const/16 v1, 0x4000

    if-gt p3, v1, :cond_4

    const-wide/32 v1, 0x2000000

    cmp-long v1, p1, v1

    if-ltz v1, :cond_4

    int-to-long v1, p3

    add-long/2addr v1, p1

    const-wide/32 v5, 0xa000000

    cmp-long p3, v1, v5

    if-gtz p3, :cond_4

    .line 131
    const-wide/16 v5, -0x80

    and-long/2addr p1, v5

    .line 132
    sub-long v5, v1, p1

    const-wide/16 v7, 0x7f

    add-long/2addr v5, v7

    const-wide/16 v7, 0x80

    div-long/2addr v5, v7

    mul-long/2addr v5, v7

    const-wide/16 v7, 0x4000

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int p3, v5

    .line 133
    int-to-long v5, p3

    add-long/2addr v5, p1

    cmp-long v1, v1, v5

    if-gtz v1, :cond_4

    .line 134
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_3
    invoke-static {p3, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    :goto_2
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    const/16 p2, 0x40

    if-le p1, p2, :cond_4

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    iget-object p2, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->needed:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 138
    :cond_4
    if-eqz p0, :cond_5

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->hits:I

    add-int/2addr p1, v4

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->hits:I

    goto :goto_3

    :cond_5
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->misses:I

    add-int/2addr p1, v4

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->misses:I

    .line 139
    :goto_3
    return-object p0

    .line 121
    :cond_6
    :goto_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static slice(Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;JI)[B
    .locals 8

    .line 44
    const/4 v0, 0x0

    if-gez p3, :cond_0

    return-object v0

    .line 45
    :cond_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 46
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, p1, v2

    .line 47
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 48
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_1

    array-length v4, v1

    int-to-long v4, v4

    cmp-long v4, v2, v4

    if-gtz v4, :cond_1

    int-to-long v4, p3

    array-length v6, v1

    int-to-long v6, v6

    sub-long/2addr v6, v2

    cmp-long v4, v4, v6

    if-gtz v4, :cond_1

    .line 49
    long-to-int p0, v2

    add-int/2addr p3, p0

    invoke-static {v1, p0, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    .line 50
    :cond_1
    goto :goto_0

    .line 51
    :cond_2
    return-object v0
.end method

.method public static written(Ljava/lang/Object;J[B)V
    .locals 2

    .line 143
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->CURRENT:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;

    .line 144
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->client:Ljava/lang/Object;

    if-ne v1, p0, :cond_1

    iget-boolean p0, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->active:Z

    if-eqz p0, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 145
    :cond_0
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$Frame;->bytes:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;-><init>(J[B)V

    invoke-interface {p0, v0}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 146
    return-void

    .line 144
    :cond_1
    :goto_0
    return-void
.end method
