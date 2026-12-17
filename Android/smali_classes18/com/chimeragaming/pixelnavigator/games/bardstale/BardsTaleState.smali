.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;
.super Ljava/lang/Object;
.source "BardsTaleState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;
    }
.end annotation


# static fields
.field static final ADDRESSES:[J

.field static final SIZES:[I


# instance fields
.field final client:Ljava/lang/Object;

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
.method static constructor <clinit>()V
    .locals 2

    .line 15
    const/16 v0, 0xd

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ADDRESSES:[J

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->SIZES:[I

    return-void

    nop

    :array_0
    .array-data 8
        0x5c
        0x200
        0x707f
        0x7d80
        0x7e00
        0x7f00
        0x6abe
        0x6b00
        0x202
        0x372
        0x328
        0x6f54
        0x327
    .end array-data

    :array_1
    .array-data 4
        0x24
        0x3
        0x4
        0x80
        0x100
        0x100
        0x42
        0x9d
        0x1
        0x1
        0x6
        0x3c
        0x7
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ranges:Ljava/util/List;

    const-string v0, "Waiting for The Bard\'s Tale"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->status:Ljava/lang/String;

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->pair:Ljava/lang/reflect/Constructor;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->read:Ljava/lang/reflect/Method;

    const/4 p1, 0x0

    :goto_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ADDRESSES:[J

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ranges:Ljava/util/List;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->pair:Ljava/lang/reflect/Constructor;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ADDRESSES:[J

    aget-wide v3, v2, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->SIZES:[I

    aget v3, v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static create(IIIII[BI[BZ[BZ)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;
    .locals 11

    .line 32
    move v5, p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt v5, v1, :cond_6

    const/4 v2, 0x6

    if-gt v5, v2, :cond_6

    const/16 v2, 0xf

    move v3, p1

    if-gt v3, v2, :cond_6

    move v4, p2

    if-gt v4, v2, :cond_6

    move v6, p3

    if-gt v6, v2, :cond_6

    const/4 v2, 0x3

    move v7, p4

    if-le v7, v2, :cond_0

    goto :goto_1

    .line 34
    :cond_0
    const/4 v2, 0x0

    move v8, v2

    :cond_1
    const/4 v9, 0x4

    if-ge v8, v9, :cond_2

    add-int v9, p6, v8

    aget-byte v9, p5, v9

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v8, v8, 0x1

    if-eq v9, v8, :cond_1

    return-object v0

    .line 35
    :cond_2
    move v8, v2

    :goto_0
    const/16 v9, 0x80

    if-ge v2, v9, :cond_4

    aget-byte v9, p7, v2

    if-eqz v9, :cond_3

    move v8, v1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    if-nez v8, :cond_5

    return-object v0

    .line 36
    :cond_5
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    move-object v0, v10

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p0

    move-object/from16 v6, p7

    move/from16 v7, p8

    move-object/from16 v8, p9

    move/from16 v9, p10

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;-><init>(IIIII[BZ[BZ)V

    return-object v10

    .line 32
    :cond_6
    :goto_1
    return-object v0
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;
    .locals 13

    .line 28
    if-eqz p0, :cond_4

    array-length v0, p0

    const/16 v1, 0x800

    if-ne v0, v1, :cond_4

    if-eqz p1, :cond_4

    array-length v0, p1

    const/16 v1, 0x2000

    if-eq v0, v1, :cond_0

    goto :goto_2

    .line 29
    :cond_0
    const/16 v0, 0x5c

    aget-byte v0, p0, v0

    and-int/lit16 v2, v0, 0xff

    const/16 v0, 0x202

    aget-byte v0, p0, v0

    and-int/lit16 v3, v0, 0xff

    const/16 v0, 0x7c

    aget-byte v0, p0, v0

    and-int/lit16 v4, v0, 0xff

    const/16 v0, 0x7b

    aget-byte v0, p0, v0

    and-int/lit16 v5, v0, 0xff

    const/16 v0, 0x7e

    aget-byte v0, p0, v0

    and-int/lit16 v6, v0, 0xff

    const/16 v0, 0x1d80

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    const/16 v0, 0x74

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x1c

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v0, v1, :cond_1

    move v10, v8

    goto :goto_0

    :cond_1
    move v10, v7

    :goto_0
    const/16 v0, 0xabe

    const/16 v1, 0xb9d

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    const/16 v0, 0x372

    aget-byte v0, p0, v0

    if-ne v0, v8, :cond_2

    move v12, v8

    goto :goto_1

    :cond_2
    move v12, v7

    :goto_1
    const/16 v8, 0x107f

    move-object v7, p1

    invoke-static/range {v2 .. v12}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->create(IIIII[BI[BZ[BZ)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-eqz v1, :cond_3

    const/16 v1, 0x328

    const/16 v2, 0x32e

    invoke-static {p0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    const/16 v1, 0xf54

    const/16 v2, 0xf90

    invoke-static {p1, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    move-result-object p0

    iput-object p0, v0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    :cond_3
    return-object v0

    .line 28
    :cond_4
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;
    .locals 20

    .line 20
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->read:Ljava/lang/reflect/Method;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->client:Ljava/lang/Object;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ranges:Ljava/util/List;

    const-wide/16 v6, 0xfa

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ADDRESSES:[J

    array-length v6, v6

    if-ge v5, v6, :cond_2

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->ADDRESSES:[J

    aget-wide v7, v6, v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-eqz v6, :cond_1

    array-length v6, v6

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->SIZES:[I

    aget v7, v7, v5

    if-eq v6, v7, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->status:Ljava/lang/String;

    return-object v3

    .line 21
    :cond_2
    const-wide/16 v5, 0x5c

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    const-wide/16 v6, 0x200

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const-wide/16 v7, 0x202

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    aget-byte v7, v7, v4

    const/4 v8, 0x2

    aget-byte v9, v6, v8

    if-eq v7, v9, :cond_3

    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->status:Ljava/lang/String;

    return-object v3

    .line 22
    :cond_3
    const/16 v7, 0x280

    new-array v7, v7, [B

    const-wide/16 v9, 0x7d80

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const/16 v10, 0x80

    invoke-static {v9, v4, v7, v4, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v11, 0x7e00

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const/16 v11, 0x100

    invoke-static {v9, v4, v7, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v9, 0x7f00

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const/16 v10, 0x180

    invoke-static {v9, v4, v7, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 23
    const/16 v9, 0xdf

    new-array v15, v9, [B

    const-wide/16 v9, 0x6abe

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const/16 v10, 0x42

    invoke-static {v9, v4, v15, v4, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-wide/16 v11, 0x6b00

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const/16 v11, 0x9d

    invoke-static {v9, v4, v15, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 24
    aget-byte v9, v5, v4

    and-int/lit16 v9, v9, 0xff

    aget-byte v6, v6, v8

    and-int/lit16 v10, v6, 0xff

    const/16 v6, 0x20

    aget-byte v6, v5, v6

    and-int/lit16 v11, v6, 0xff

    const/16 v6, 0x1f

    aget-byte v6, v5, v6

    and-int/lit16 v12, v6, 0xff

    const/16 v6, 0x22

    aget-byte v6, v5, v6

    and-int/lit16 v13, v6, 0xff

    const-wide/16 v16, 0x707f

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v14, v6

    check-cast v14, [B

    const/16 v6, 0x18

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x1c

    const/4 v8, 0x1

    if-ne v5, v6, :cond_4

    move/from16 v17, v8

    goto :goto_2

    :cond_4
    move/from16 v17, v4

    :goto_2
    const-wide/16 v5, 0x372

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    aget-byte v5, v5, v4

    if-ne v5, v8, :cond_5

    move/from16 v19, v8

    goto :goto_3

    :cond_5
    move/from16 v19, v4

    :goto_3
    const/4 v5, 0x0

    move-object v6, v15

    move v15, v5

    move-object/from16 v16, v7

    move-object/from16 v18, v6

    invoke-static/range {v9 .. v19}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->create(IIIII[BI[BZ[BZ)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;

    move-result-object v5

    if-eqz v5, :cond_8

    iget-boolean v6, v5, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->battle:Z

    if-eqz v6, :cond_8

    const-wide/16 v6, 0x328

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const-wide/16 v9, 0x327

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    move v9, v4

    :cond_6
    :goto_4
    const/4 v10, 0x6

    if-ge v9, v10, :cond_7

    aget-byte v10, v6, v9

    add-int/lit8 v9, v9, 0x1

    aget-byte v11, v7, v9

    if-eq v10, v11, :cond_6

    move v8, v4

    goto :goto_4

    :cond_7
    if-eqz v8, :cond_8

    const-wide/16 v7, 0x6f54

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    move-result-object v0

    iput-object v0, v5, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->encounter:Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleBattle;

    :cond_8
    if-nez v5, :cond_9

    const-string v0, "Waiting for gameplay"

    goto :goto_5

    :cond_9
    const-string v0, "Live"

    :goto_5
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    .line 25
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState;->status:Ljava/lang/String;

    return-object v3
.end method
