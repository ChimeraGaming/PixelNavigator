.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;
.super Ljava/lang/Object;
.source "PoolRadianceState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Actor;
    }
.end annotation


# instance fields
.field final client:Ljava/lang/Object;

.field final guards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field final ranges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final read:Ljava/lang/reflect/Method;

.field public volatile status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->ranges:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guards:Ljava/util/List;

    const-string v0, "Waiting for Pool of Radiance"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->status:Ljava/lang/String;

    .line 16
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->client:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->read:Ljava/lang/reflect/Method;

    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v0, 0x0

    const/16 p1, 0x800

    invoke-virtual {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->range(JI)V

    const-wide/16 v0, 0x6000

    const/16 p1, 0x2000

    invoke-virtual {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->range(JI)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v1, 0xa6

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v1, 0x600

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v1, 0x6b

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guards:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/16 v3, 0x75d5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;
    .locals 12

    .line 22
    const/4 v0, 0x0

    if-eqz p0, :cond_10

    array-length v1, p0

    const/16 v2, 0x800

    if-ne v1, v2, :cond_10

    if-eqz p1, :cond_10

    array-length v1, p1

    const/16 v2, 0x2000

    if-eq v1, v2, :cond_0

    goto/16 :goto_6

    :cond_0
    const/16 v1, 0xa6

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v1

    const/16 v2, 0x6b

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    const/16 v3, 0x6c

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v3

    const/4 v4, 0x1

    if-eq v1, v4, :cond_1

    const/4 v5, 0x2

    if-eq v1, v5, :cond_1

    const/4 v5, 0x5

    if-eq v1, v5, :cond_1

    const/4 v5, 0x7

    if-eq v1, v5, :cond_1

    return-object v0

    :cond_1
    const/16 v1, 0x1d

    if-gt v2, v1, :cond_10

    const/16 v1, 0x20

    if-gt v3, v1, :cond_10

    const/16 v3, 0x602

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v3

    const/4 v5, 0x3

    if-gt v3, v5, :cond_10

    const/16 v3, 0x600

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v3

    const/16 v5, 0xf

    if-gt v3, v5, :cond_10

    const/16 v3, 0x601

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v3

    if-le v3, v5, :cond_2

    goto/16 :goto_6

    :cond_2
    const/16 v3, 0x19

    if-lt v2, v3, :cond_4

    const/16 v3, 0x1b

    if-gt v2, v3, :cond_4

    const/16 v2, 0x15d5

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    const/16 v3, 0x30

    if-ge v2, v3, :cond_3

    const/16 v2, 0x15d6

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v2

    const/16 v3, 0x2d

    if-lt v2, v3, :cond_4

    :cond_3
    return-object v0

    .line 23
    :cond_4
    const/16 v2, 0x10

    new-array v3, v2, [Z

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    const/4 v8, 0x6

    if-ge v6, v8, :cond_e

    add-int/lit16 v8, v6, 0x170b

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v8

    const/16 v9, 0xff

    if-ne v8, v9, :cond_5

    goto :goto_5

    :cond_5
    if-ge v8, v2, :cond_d

    aget-boolean v9, v3, v8

    if-eqz v9, :cond_6

    goto :goto_4

    :cond_6
    aput-boolean v4, v3, v8

    mul-int/lit8 v8, v8, 0x75

    add-int/2addr v8, v4

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v9

    const/16 v10, 0x11

    if-eq v9, v10, :cond_b

    const/16 v10, 0x12

    if-eq v9, v10, :cond_b

    move v9, v5

    move v10, v9

    :goto_1
    const/16 v11, 0x8

    if-ge v9, v11, :cond_a

    add-int v11, v8, v9

    invoke-static {p1, v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v11

    if-nez v11, :cond_7

    goto :goto_3

    :cond_7
    if-lt v11, v1, :cond_9

    const/16 v10, 0x7e

    if-le v11, v10, :cond_8

    goto :goto_2

    :cond_8
    add-int/lit8 v9, v9, 0x1

    move v10, v4

    goto :goto_1

    :cond_9
    :goto_2
    return-object v0

    :cond_a
    :goto_3
    if-nez v10, :cond_c

    return-object v0

    :cond_b
    add-int/lit8 v8, v8, 0x1

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v9

    if-lt v9, v4, :cond_d

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->u([BI)I

    move-result v8

    const/16 v9, 0x74

    if-le v8, v9, :cond_c

    goto :goto_4

    :cond_c
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_d
    :goto_4
    return-object v0

    :cond_e
    :goto_5
    if-nez v7, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    invoke-direct {v0, p0, p1, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;-><init>([B[BI)V

    return-object v0

    .line 22
    :cond_10
    :goto_6
    return-object v0
.end method

.method static guard(Ljava/util/Map;J[BII)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;J[BII)Z"
        }
    .end annotation

    .line 20
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    const/4 p1, 0x0

    if-eqz p0, :cond_3

    array-length p2, p0

    if-eq p2, p5, :cond_0

    goto :goto_1

    :cond_0
    move p2, p1

    :goto_0
    if-ge p2, p5, :cond_2

    aget-byte v0, p0, p2

    add-int v1, p4, p2

    aget-byte v1, p3, v1

    if-eq v0, v1, :cond_1

    return p1

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return p1
.end method

.method static u([BI)I
    .locals 1

    .line 21
    if-ltz p1, :cond_1

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method


# virtual methods
.method range(JI)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    nop

    :goto_0
    if-lez p3, :cond_0

    const-wide/16 v0, 0xff

    and-long/2addr v0, p1

    long-to-int v0, v0

    rsub-int v0, v0, 0x100

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->ranges:Ljava/util/List;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    int-to-long v1, v0

    add-long/2addr p1, v1

    sub-int/2addr p3, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;
    .locals 13

    .line 18
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->client:Ljava/lang/Object;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->ranges:Ljava/util/List;

    const-wide/16 v3, 0xfa

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/16 v1, 0x800

    new-array v2, v1, [B

    const/16 v5, 0x2000

    new-array v12, v5, [B

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0x100

    if-ge v6, v1, :cond_2

    int-to-long v8, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    if-eqz v8, :cond_1

    array-length v9, v8

    if-eq v9, v7, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v8, v5, v2, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v6, v6, 0x100

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    move-result-object v0

    return-object v0

    :cond_2
    const/16 v1, 0x6000

    :goto_2
    const v6, 0x8000

    if-ge v1, v6, :cond_5

    int-to-long v8, v1

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-eqz v6, :cond_4

    array-length v8, v6

    if-eq v8, v7, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit16 v8, v1, -0x6000

    invoke-static {v6, v5, v12, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v1, v1, 0x100

    goto :goto_2

    :cond_4
    :goto_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    move-result-object v0

    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->client:Ljava/lang/Object;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guards:Ljava/util/List;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v5, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/16 v9, 0xa6

    const/4 v10, 0x1

    const-wide/16 v6, 0xa6

    move-object v5, v0

    move-object v8, v2

    invoke-static/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guard(Ljava/util/Map;J[BII)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v9, 0x600

    const/4 v10, 0x3

    const-wide/16 v6, 0x600

    move-object v5, v0

    move-object v8, v2

    invoke-static/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guard(Ljava/util/Map;J[BII)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v9, 0x6b

    const/4 v10, 0x2

    const-wide/16 v6, 0x6b

    move-object v5, v0

    move-object v8, v2

    invoke-static/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guard(Ljava/util/Map;J[BII)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v10, 0x15d5

    const/4 v11, 0x2

    const-wide/16 v7, 0x75d5

    move-object v6, v0

    move-object v9, v12

    invoke-static/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->guard(Ljava/util/Map;J[BII)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_5

    :cond_6
    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    move-result-object v0

    if-nez v0, :cond_7

    const-string v1, "Waiting for gameplay"

    goto :goto_4

    :cond_7
    const-string v1, "Live"

    :goto_4
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->status:Ljava/lang/String;

    return-object v0

    :cond_8
    :goto_5
    const-string v0, "Entering area"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->unavailable()Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;

    move-result-object v0

    return-object v0
.end method

.method unavailable()Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;
    .locals 1

    .line 19
    const-string v0, "Connection interrupted"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState;->status:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method
