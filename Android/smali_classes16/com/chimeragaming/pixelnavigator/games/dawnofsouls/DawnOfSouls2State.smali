.class public final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;
.super Ljava/lang/Object;
.source "DawnOfSouls2State.java"


# static fields
.field private static final ANIMATION_OFFSET:I = 0x8490

.field private static final CONTROL_OFFSET:I = 0x14d88

.field private static final DRAW_OFFSET:I = 0xb804

.field private static final GLOBAL:J = 0x2001f20L

.field private static final MAP_COUNT:I = 0x189

.field private static final PATCH:[B

.field private static final POINTER_OFFSET:I = 0x15624

.field private static final POSITION_OFFSET:I = 0xa84

.field private static final POSITION_SIZE:I = 0x524

.field private static final RECORD_SIZE:I = 0x54

.field private static final SHAPE_OFFSET:I = 0x8370

.field private static final STATE:J = 0x2001f1cL

.field private static final TABLE:J = 0x824a2a8L

.field private static final TABLE_HASH:Ljava/lang/String; = "ae010d73eb5bd5540cbf0aa54c5991fd7be8d35eb5ea9f5593db83052a04ee63"

.field private static final WORLD_FRAMES:[J


# instance fields
.field private final client:Ljava/lang/Object;

.field private context:J

.field private volatile doorProbes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[I>;"
        }
    .end annotation
.end field

.field private fieldRoot:J

.field private gameRoot:J

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final read:Ljava/lang/reflect/Method;

.field private records:[B

.field private resourceTables:[B

.field private spriteShapes:[B

.field public volatile status:Ljava/lang/String;

.field private tsaPointers:[B

.field private verifiedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const/16 v0, 0xa

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->WORLD_FRAMES:[J

    .line 23
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->PATCH:[B

    return-void

    nop

    :array_0
    .array-data 8
        0x85bebaa
        0x85bebe2
        0x85bec06
        0x85bec2a
        0x85bec4e
        0x85bec7e
        0x85beca2
        0x85becc6
        0x85becf2
        0x85bed16
    .end array-data

    :array_1
    .array-data 1
        0x6ct
        -0x7et
        -0x77t
        -0x7et
        -0x72t
        -0x7et
        -0x7ct
        -0x7ft
        0x40t
        -0x7et
        0x61t
        -0x7et
        -0x7ft
        -0x7et
        -0x74t
        -0x7et
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->doorProbes:Ljava/util/Map;

    .line 31
    const-string v0, "Waiting for Final Fantasy II"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    .line 34
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->pair:Ljava/lang/reflect/Constructor;

    .line 35
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->read:Ljava/lang/reflect/Method;

    .line 36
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

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->client:Ljava/lang/Object;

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
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 52
    new-array v0, p3, [B

    .line 53
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    .line 54
    sub-int v3, p3, v2

    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-long v4, v2

    add-long/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 55
    if-eqz v4, :cond_1

    array-length v5, v4

    if-eq v5, v3, :cond_0

    goto :goto_1

    .line 56
    :cond_0
    invoke-static {v4, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    .line 55
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 58
    :cond_2
    return-object v0
.end method

.method private static canvasRanks([BZJJ[B)[I
    .locals 19

    .line 246
    move-object/from16 v0, p0

    move-wide/from16 v1, p4

    move-object/from16 v3, p6

    const/16 v4, 0x18

    new-array v5, v4, [I

    .line 247
    const/4 v7, 0x0

    :goto_0
    if-ge v7, v4, :cond_0

    aput v7, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 248
    :cond_0
    if-eqz p1, :cond_8

    const-wide/16 v8, 0x0

    cmp-long v10, p2, v8

    if-eqz v10, :cond_8

    .line 249
    const/16 v10, 0x120

    invoke-static {v1, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v11

    if-eqz v11, :cond_7

    array-length v11, v3

    if-eq v11, v10, :cond_1

    const/4 v1, 0x0

    goto :goto_4

    .line 250
    :cond_1
    new-array v10, v4, [Z

    .line 251
    move-wide/from16 v13, p2

    move-wide v15, v8

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v4, :cond_6

    .line 252
    sub-long v6, v13, v1

    .line 253
    cmp-long v17, v6, v8

    if-ltz v17, :cond_5

    array-length v12, v3

    move-object/from16 v18, v5

    int-to-long v4, v12

    cmp-long v4, v6, v4

    if-gez v4, :cond_5

    const-wide/16 v4, 0xc

    rem-long v4, v6, v4

    cmp-long v4, v4, v8

    if-eqz v4, :cond_2

    const/4 v1, 0x0

    goto :goto_3

    .line 254
    :cond_2
    long-to-int v4, v6

    add-int/lit8 v5, v4, 0x8

    aget-byte v5, v3, v5

    and-int/lit16 v5, v5, 0xff

    .line 255
    const/16 v6, 0x18

    if-ge v5, v6, :cond_4

    aget-boolean v6, v10, v5

    if-nez v6, :cond_4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v6

    cmp-long v6, v6, v15

    if-eqz v6, :cond_3

    goto :goto_2

    .line 256
    :cond_3
    const/4 v6, 0x1

    aput-boolean v6, v10, v5

    aput v5, v18, v11

    add-int/lit8 v4, v4, 0x4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v4

    .line 251
    add-int/lit8 v11, v11, 0x1

    move-wide v15, v13

    move-wide v13, v4

    move-object/from16 v5, v18

    const/16 v4, 0x18

    goto :goto_1

    .line 255
    :cond_4
    :goto_2
    const/4 v1, 0x0

    return-object v1

    .line 253
    :cond_5
    const/4 v1, 0x0

    :goto_3
    return-object v1

    .line 258
    :cond_6
    move-object/from16 v18, v5

    const/4 v1, 0x0

    cmp-long v2, v13, v8

    if-eqz v2, :cond_9

    return-object v1

    .line 249
    :cond_7
    const/4 v1, 0x0

    :goto_4
    return-object v1

    .line 248
    :cond_8
    move-object/from16 v18, v5

    .line 260
    :cond_9
    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x1

    const/16 v3, 0x18

    aput v3, v1, v2

    const/16 v2, 0x9

    const/4 v4, 0x0

    aput v2, v1, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    new-array v5, v2, [I

    .line 261
    move v6, v4

    move v7, v6

    :goto_5
    if-ge v6, v3, :cond_b

    aget v3, v18, v6

    .line 262
    mul-int/lit8 v8, v3, 0x34

    add-int/lit8 v8, v8, 0x44

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v9

    const v10, 0xffff

    if-ne v9, v10, :cond_a

    goto :goto_6

    .line 263
    :cond_a
    add-int/lit8 v8, v8, 0x2d

    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawGroup(I)I

    move-result v8

    aget-object v9, v1, v8

    aget v10, v5, v8

    add-int/lit8 v11, v10, 0x1

    aput v11, v5, v8

    aput v3, v9, v10

    add-int/lit8 v7, v7, 0x1

    .line 261
    :goto_6
    add-int/lit8 v6, v6, 0x1

    const/16 v3, 0x18

    goto :goto_5

    .line 265
    :cond_b
    const/16 v3, 0x18

    new-array v6, v3, [I

    new-array v3, v7, [Ljava/lang/Integer;

    .line 266
    move v8, v4

    move v9, v8

    :goto_7
    if-ge v8, v2, :cond_11

    .line 269
    if-nez p1, :cond_f

    move v10, v4

    :goto_8
    aget v11, v5, v8

    if-ge v10, v11, :cond_f

    move v11, v10

    :goto_9
    aget v12, v5, v8

    if-ge v11, v12, :cond_e

    .line 270
    aget-object v12, v1, v8

    aget v12, v12, v10

    aget-object v13, v1, v8

    aget v13, v13, v11

    .line 271
    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawSum([BI)I

    move-result v14

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawSum([BI)I

    move-result v15

    if-lt v14, v15, :cond_c

    if-ge v13, v12, :cond_d

    :cond_c
    aget-object v14, v1, v8

    aput v13, v14, v10

    aget-object v13, v1, v8

    aput v12, v13, v11

    .line 269
    :cond_d
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    :cond_e
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 273
    :cond_f
    move v10, v4

    :goto_a
    aget v11, v5, v8

    if-ge v10, v11, :cond_10

    .line 274
    aget-object v11, v1, v8

    aget v11, v11, v10

    aput v9, v6, v11

    add-int/lit8 v12, v9, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v3, v9

    .line 273
    add-int/lit8 v10, v10, 0x1

    move v9, v12

    goto :goto_a

    .line 266
    :cond_10
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 277
    :cond_11
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;-><init>([B[I)V

    invoke-static {v3, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 282
    const/16 v0, 0x18

    new-array v0, v0, [I

    const/high16 v1, -0x80000000

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 283
    move v6, v4

    :goto_b
    if-ge v6, v7, :cond_12

    aget-object v1, v3, v6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v6, v0, v1

    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 284
    :cond_12
    return-object v0
.end method

.method private static cellAddress(JI)J
    .locals 4

    .line 47
    ushr-int/lit8 v0, p2, 0xc

    if-nez v0, :cond_0

    const/16 v0, 0x4d70

    goto :goto_0

    :cond_0
    const/16 v0, 0x5f70

    :goto_0
    int-to-long v0, v0

    add-long/2addr p0, v0

    and-int/lit16 p2, p2, 0xfff

    int-to-long v0, p2

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    add-long/2addr p0, v0

    return-wide p0
.end method

.method private static decode([B[B[BJ[B[B[B[B[B[B[B[B[B[B[B[ILjava/util/Map;J)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BJ[B[B[B[B[B[B[B[B[B[B[B[I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;J)",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;"
        }
    .end annotation

    .line 173
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p15

    const/4 v7, 0x0

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v8

    const/4 v9, 0x4

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v10

    mul-int/lit8 v10, v10, 0x10

    const/4 v11, 0x6

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    .line 174
    const/16 v11, 0x189

    const/4 v12, 0x0

    if-ge v8, v11, :cond_22

    const/16 v11, 0x20

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v11

    if-ne v8, v11, :cond_22

    const/16 v11, 0x2e

    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v11

    if-eq v8, v11, :cond_0

    move-object v0, v12

    goto/16 :goto_e

    .line 175
    :cond_0
    const/16 v11, 0x2c

    const/4 v13, 0x1

    if-nez v8, :cond_1

    const/16 v14, 0x1000

    if-ne v10, v14, :cond_2

    if-ne v2, v14, :cond_2

    aget-byte v14, v3, v11

    if-ne v14, v13, :cond_2

    :cond_1
    if-eqz v8, :cond_3

    const/16 v14, 0x300

    if-ne v10, v14, :cond_2

    if-ne v2, v14, :cond_2

    aget-byte v14, v3, v11

    if-eqz v14, :cond_3

    .line 176
    :cond_2
    return-object v12

    .line 177
    :cond_3
    mul-int/lit8 v15, v8, 0x54

    add-int/lit8 v14, v15, 0x40

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v14

    and-int/lit16 v14, v14, 0x7fff

    const/16 v13, 0x48

    if-lt v14, v13, :cond_4

    return-object v12

    .line 178
    :cond_4
    const/16 v13, 0x44

    if-eqz v8, :cond_8

    .line 179
    const/16 v9, 0x4b4

    const/16 v11, 0x90c

    filled-new-array {v9, v11, v7}, [I

    move-result-object v9

    const/16 v11, 0x42

    const/16 v7, 0x46

    filled-new-array {v11, v13, v7}, [I

    move-result-object v7

    .line 180
    const/16 v11, 0x40

    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v20

    mul-int/lit8 v11, v14, 0x4

    move-object/from16 v13, p2

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v23

    cmp-long v11, v20, v23

    if-eqz v11, :cond_5

    return-object v12

    .line 181
    :cond_5
    const/4 v11, 0x0

    :goto_0
    const/4 v13, 0x3

    if-ge v11, v13, :cond_8

    .line 182
    aget v13, v7, v11

    add-int/2addr v13, v15

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v13

    and-int/lit16 v13, v13, 0x7fff

    .line 183
    aget v20, v9, v11

    const/16 v17, 0x4

    mul-int/lit8 v13, v13, 0x4

    add-int v13, v20, v13

    .line 184
    if-ltz v13, :cond_7

    add-int/lit8 v12, v13, 0x4

    array-length v0, v1

    if-gt v12, v0, :cond_7

    mul-int/lit8 v0, v11, 0x4

    add-int/lit8 v0, v0, 0x34

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v23

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v12

    cmp-long v0, v23, v12

    if-eqz v0, :cond_6

    goto :goto_1

    .line 181
    :cond_6
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    const/4 v12, 0x0

    goto :goto_0

    .line 184
    :cond_7
    :goto_1
    const/4 v0, 0x0

    return-object v0

    .line 187
    :cond_8
    const/16 v0, 0x24

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v0

    const/4 v1, 0x4

    shr-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x8

    const/16 v7, 0x26

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v7

    shr-int/2addr v7, v1

    add-int/lit8 v7, v7, 0x8

    .line 188
    if-nez v8, :cond_9

    rem-int/2addr v0, v10

    rem-int/2addr v7, v2

    :cond_9
    move v12, v0

    move v13, v7

    .line 189
    if-ge v12, v10, :cond_21

    if-lt v13, v2, :cond_a

    goto/16 :goto_d

    .line 190
    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 191
    const/4 v1, 0x0

    const/4 v7, 0x0

    :goto_2
    const/16 v9, 0x18

    if-ge v7, v9, :cond_17

    .line 192
    mul-int/lit8 v21, v7, 0x34

    const/16 v22, 0x44

    add-int/lit8 v9, v21, 0x44

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v11

    move/from16 v21, v14

    add-int/lit8 v14, v9, 0x4

    invoke-static {v4, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v14

    .line 193
    move-object/from16 p2, v1

    mul-int/lit8 v1, v7, 0x20

    move/from16 v37, v12

    add-int/lit8 v12, v1, 0xc

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v30

    .line 194
    const v12, 0xffff

    if-eq v11, v12, :cond_16

    const/16 v12, 0xff

    if-eq v11, v12, :cond_16

    and-int/lit8 v12, v14, 0x1

    if-eqz v12, :cond_16

    invoke-static/range {v30 .. v31}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->rom(J)Z

    move-result v12

    if-eqz v12, :cond_16

    const-wide/32 v23, 0x8ede198

    cmp-long v12, v30, v23

    if-nez v12, :cond_b

    move-object/from16 v12, p10

    move/from16 v38, v13

    const/4 v11, 0x3

    goto/16 :goto_6

    .line 197
    :cond_b
    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v23

    const-wide/32 v25, 0x8370

    add-long v25, p3, v25

    mul-int/lit8 v1, v7, 0xc

    move/from16 v38, v13

    int-to-long v12, v1

    add-long v25, v25, v12

    cmp-long v12, v23, v25

    if-eqz v12, :cond_c

    move-object/from16 v12, p10

    const/4 v11, 0x3

    goto/16 :goto_6

    .line 198
    :cond_c
    add-int/lit8 v1, v1, 0x8

    move-object/from16 v12, p10

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v5

    move-object/from16 v1, p9

    invoke-static {v1, v5, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->effectiveSprite([BJI)I

    move-result v25

    .line 199
    mul-int/lit8 v5, v7, 0x10

    add-int/lit8 v5, v5, 0x5

    aget-byte v5, p11, v5

    const/16 v6, 0xff

    and-int/2addr v5, v6

    .line 200
    if-ltz v25, :cond_15

    const/16 v6, 0xf

    if-le v5, v6, :cond_d

    const/4 v11, 0x3

    goto/16 :goto_6

    .line 201
    :cond_d
    add-int/lit8 v6, v9, 0xe

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v6

    const/4 v11, 0x4

    shr-int/2addr v6, v11

    add-int/lit8 v6, v6, 0x8

    add-int/lit8 v13, v9, 0x10

    invoke-static {v4, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v13

    shr-int/2addr v13, v11

    add-int/lit8 v13, v13, 0x8

    .line 202
    if-nez v8, :cond_e

    rem-int/2addr v6, v10

    rem-int/2addr v13, v2

    :cond_e
    if-ge v6, v10, :cond_14

    if-lt v13, v2, :cond_f

    const/4 v11, 0x3

    goto/16 :goto_6

    .line 203
    :cond_f
    const/16 v11, 0x2c

    aget-byte v16, v3, v11

    if-nez v16, :cond_10

    add-int/lit8 v16, v9, 0x32

    aget-byte v16, v4, v16

    const/16 v18, 0x3

    and-int/lit8 v16, v16, 0x3

    shl-int/lit8 v16, v16, 0x10

    add-int/lit8 v23, v9, 0x2d

    aget-byte v11, v4, v23

    const/16 v1, 0xff

    and-int/2addr v11, v1

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawGroup(I)I

    move-result v11

    shl-int/lit8 v11, v11, 0x12

    or-int v11, v16, v11

    aget-byte v3, v4, v23

    and-int/2addr v3, v1

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawPriority(I)I

    move-result v1

    const/16 v3, 0x18

    shl-int/2addr v1, v3

    or-int/2addr v1, v11

    or-int/2addr v1, v14

    move/from16 v29, v1

    goto :goto_3

    :cond_10
    move/from16 v29, v14

    .line 204
    :goto_3
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    add-int/lit8 v3, v9, 0x9

    aget-byte v3, v4, v3

    const/16 v11, 0xff

    and-int/2addr v3, v11

    if-nez v7, :cond_11

    const/16 v32, 0x1

    goto :goto_4

    :cond_11
    const/16 v32, 0x0

    :goto_4
    add-int/lit8 v11, v9, 0x1c

    .line 205
    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->signed([BI)I

    move-result v33

    add-int/lit8 v9, v9, 0x1e

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->signed([BI)I

    move-result v9

    const/4 v11, 0x3

    add-int/lit8 v34, v9, -0x3

    if-nez p16, :cond_12

    const/high16 v9, -0x80000000

    goto :goto_5

    :cond_12
    aget v9, p16, v7

    :goto_5
    move/from16 v36, v9

    move-object/from16 v23, v1

    move/from16 v24, v7

    move/from16 v26, v6

    move/from16 v27, v13

    move/from16 v28, v3

    move/from16 v35, v5

    invoke-direct/range {v23 .. v36}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;-><init>(IIIIIIJZIIII)V

    .line 206
    if-nez v7, :cond_13

    goto :goto_7

    :cond_13
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 202
    :cond_14
    const/4 v11, 0x3

    goto :goto_6

    .line 200
    :cond_15
    const/4 v11, 0x3

    goto :goto_6

    .line 194
    :cond_16
    move-object/from16 v12, p10

    move/from16 v38, v13

    const/4 v11, 0x3

    .line 191
    :goto_6
    move-object/from16 v1, p2

    :goto_7
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, p6

    move-object/from16 v5, p8

    move-object/from16 v6, p15

    move/from16 v14, v21

    move/from16 v12, v37

    move/from16 v13, v38

    goto/16 :goto_2

    .line 208
    :cond_17
    move-object/from16 p2, v1

    move/from16 v37, v12

    move/from16 v38, v13

    move/from16 v21, v14

    if-nez v8, :cond_20

    .line 209
    move-object/from16 v1, p15

    array-length v3, v1

    const/16 v5, 0x78

    if-eq v3, v5, :cond_18

    const/4 v0, 0x0

    return-object v0

    .line 210
    :cond_18
    move-object/from16 v3, p14

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v6

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_19

    const/16 v6, 0x9

    goto :goto_8

    :cond_19
    const/16 v6, 0xa

    .line 211
    :goto_8
    move v7, v5

    :goto_9
    if-ge v7, v6, :cond_1f

    .line 212
    mul-int/lit8 v9, v7, 0xc

    aget-byte v11, v1, v9

    const/16 v12, 0xff

    and-int/2addr v11, v12

    .line 213
    sget-object v12, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->WORLD_FRAMES:[J

    array-length v12, v12

    if-lt v11, v12, :cond_1a

    move/from16 v5, v38

    const/16 v16, 0x18

    const/16 v18, 0x1

    goto :goto_b

    .line 214
    :cond_1a
    add-int/lit8 v12, v9, 0x2

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v12

    mul-int/lit8 v12, v12, 0x8

    add-int/lit8 v12, v12, 0x8

    add-int/lit8 v9, v9, 0x4

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v9

    mul-int/lit8 v9, v9, 0x8

    add-int/lit8 v9, v9, 0x8

    .line 215
    if-ge v12, v10, :cond_1e

    if-lt v9, v2, :cond_1b

    move/from16 v5, v38

    const/16 v16, 0x18

    const/16 v18, 0x1

    goto :goto_b

    .line 216
    :cond_1b
    const/4 v13, 0x4

    if-gt v7, v13, :cond_1c

    const/16 v14, 0x33

    aget-byte v14, v4, v14

    add-int/2addr v14, v9

    move/from16 v5, v38

    if-le v14, v5, :cond_1d

    const/4 v14, 0x0

    goto :goto_a

    :cond_1c
    move/from16 v5, v38

    :cond_1d
    const/4 v14, 0x2

    .line 217
    :goto_a
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    add-int/lit8 v23, v7, 0x18

    add-int/lit8 v24, v11, 0x64

    const/16 v16, 0x18

    shl-int/lit8 v14, v14, 0x18

    const/16 v18, 0x1

    or-int/lit8 v28, v14, 0x1

    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->WORLD_FRAMES:[J

    aget-wide v29, v14, v11

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v27, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v22, v13

    move/from16 v25, v12

    move/from16 v26, v9

    invoke-direct/range {v22 .. v34}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;-><init>(IIIIIIJZIII)V

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 215
    :cond_1e
    move/from16 v5, v38

    const/16 v16, 0x18

    const/16 v18, 0x1

    .line 211
    :goto_b
    add-int/lit8 v7, v7, 0x1

    move/from16 v38, v5

    const/4 v5, 0x0

    goto :goto_9

    :cond_1f
    move/from16 v5, v38

    goto :goto_c

    .line 208
    :cond_20
    move-object/from16 v3, p14

    move/from16 v5, v38

    .line 220
    :goto_c
    const/16 v1, 0x4d

    aget-byte v1, v4, v1

    const/16 v4, 0xff

    and-int/lit16 v14, v1, 0xff

    move/from16 v1, v21

    .line 221
    const-wide/32 v6, 0x824a2a8

    int-to-long v11, v15

    add-long v17, v11, v6

    .line 222
    invoke-static/range {p14 .. p14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->worldVariant([B)I

    move-result v23

    .line 221
    move v9, v10

    move v10, v2

    move v11, v1

    move/from16 v12, v37

    move v13, v5

    move-wide/from16 v15, p3

    move-object/from16 v19, v0

    move-object/from16 v20, p2

    move-object/from16 v21, p12

    move-object/from16 v22, p13

    move-object/from16 v24, p17

    move-wide/from16 v25, p18

    invoke-static/range {v8 .. v26}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;->forFinalFantasy2(IIIIIIIJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BILjava/util/Map;J)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 189
    :cond_21
    :goto_d
    const/4 v0, 0x0

    return-object v0

    .line 174
    :cond_22
    move-object v0, v12

    :goto_e
    return-object v0
.end method

.method public static decodeCaptured([B[B[B)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 35

    .line 291
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_10

    if-eqz v1, :cond_10

    array-length v4, v1

    const/high16 v5, 0x40000

    if-lt v4, v5, :cond_10

    array-length v4, v0

    const v5, 0x25239c

    if-lt v4, v5, :cond_10

    if-eqz v2, :cond_10

    array-length v4, v2

    const/16 v6, 0x200

    if-eq v4, v6, :cond_0

    goto/16 :goto_8

    .line 293
    :cond_0
    const/16 v4, 0x1f1c

    const/16 v6, 0x1f28

    :try_start_0
    invoke-static {v1, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->isSecond([B)Z

    move-result v6

    if-eqz v6, :cond_f

    const/16 v6, 0x99c

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v6

    const-wide/32 v8, 0x2001f20

    cmp-long v6, v6, v8

    if-eqz v6, :cond_1

    goto/16 :goto_7

    .line 294
    :cond_1
    const/16 v6, 0xa0

    const/16 v7, 0xbe

    invoke-static {v0, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->header([B)Z

    move-result v6

    if-eqz v6, :cond_e

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->PATCH:[B

    const v7, 0x19a324

    const v8, 0x19a334

    invoke-static {v0, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v6, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-nez v6, :cond_2

    goto/16 :goto_6

    .line 295
    :cond_2
    const/16 v6, 0x32bc

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v6

    const/4 v8, 0x0

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v9

    const-wide/16 v11, 0x10

    add-long/2addr v9, v11

    .line 296
    const/16 v4, 0xd0

    invoke-static {v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v11

    if-eqz v11, :cond_d

    const/16 v11, 0x1cc

    invoke-static {v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v11

    if-nez v11, :cond_3

    goto/16 :goto_5

    .line 297
    :cond_3
    const-wide/32 v11, 0x2000000

    sub-long v13, v6, v11

    long-to-int v13, v13

    add-int/lit16 v14, v13, 0xc4

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v14

    .line 298
    const v4, 0x198a0

    invoke-static {v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v4

    if-eqz v4, :cond_c

    sub-long/2addr v9, v11

    long-to-int v4, v9

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v9

    cmp-long v9, v9, v14

    if-eqz v9, :cond_4

    goto/16 :goto_4

    .line 299
    :cond_4
    sub-long v9, v14, v11

    long-to-int v9, v9

    .line 300
    add-int/lit8 v10, v9, 0x4

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v17

    const-wide/32 v19, 0x8ede010

    cmp-long v10, v17, v19

    if-nez v10, :cond_b

    const v10, 0x15624

    add-int/2addr v10, v9

    add-int/lit8 v5, v10, 0x8

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v18

    const-wide/32 v20, 0x20029a4

    cmp-long v5, v18, v20

    if-nez v5, :cond_b

    add-int/lit8 v5, v10, 0xc

    .line 301
    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v18

    const-wide/16 v20, 0x94

    add-long v6, v6, v20

    cmp-long v5, v18, v6

    if-eqz v5, :cond_5

    goto/16 :goto_3

    .line 302
    :cond_5
    const/16 v5, 0x29a4

    const/16 v6, 0x2ec8

    invoke-static {v1, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    .line 303
    add-int/lit8 v6, v10, 0x24

    invoke-static {v1, v10, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    .line 304
    add-int/lit16 v4, v4, 0x1c8

    move v10, v9

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v8

    const/16 v4, 0x20

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v20

    .line 305
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v18

    if-eqz v18, :cond_6

    const/16 v18, 0x1f

    aget-byte v6, v6, v18

    if-eqz v6, :cond_6

    const/4 v6, 0x1

    move/from16 v19, v6

    goto :goto_0

    :cond_6
    const/16 v19, 0x0

    .line 306
    :goto_0
    const-wide/16 v22, 0x0

    if-eqz v19, :cond_7

    cmp-long v6, v20, v22

    if-eqz v6, :cond_7

    const/16 v6, 0x120

    invoke-static {v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v6

    if-nez v6, :cond_7

    return-object v3

    .line 307
    :cond_7
    if-eqz v19, :cond_8

    cmp-long v6, v20, v22

    if-eqz v6, :cond_8

    sub-long v6, v8, v11

    long-to-int v6, v6

    add-int/lit16 v7, v6, 0x120

    invoke-static {v1, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    goto :goto_1

    :cond_8
    const/4 v6, 0x0

    new-array v6, v6, [B

    :goto_1
    move-object/from16 v24, v6

    .line 308
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v6

    if-nez v6, :cond_9

    move-object/from16 v31, v3

    goto :goto_2

    :cond_9
    move-object/from16 v18, v5

    move-wide/from16 v22, v8

    invoke-static/range {v18 .. v24}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->canvasRanks([BZJJ[B)[I

    move-result-object v6

    move-object/from16 v31, v6

    .line 309
    :goto_2
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v4

    if-eqz v4, :cond_a

    if-nez v31, :cond_a

    return-object v3

    .line 310
    :cond_a
    const v4, 0x24a2a8

    const v6, 0x25239c

    invoke-static {v0, v4, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    const v7, 0x249540

    invoke-static {v0, v7, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 311
    const v7, 0x247d94

    const v8, 0x247eb4

    invoke-static {v0, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v17

    add-int/lit16 v7, v13, 0x94

    const/16 v8, 0xd0

    add-int/2addr v13, v8

    invoke-static {v1, v7, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v20

    const v7, 0x14d88

    add-int v9, v10, v7

    add-int/lit8 v7, v9, 0x50

    .line 312
    invoke-static {v1, v9, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v21

    const v7, 0x8490

    add-int v9, v10, v7

    add-int/lit16 v7, v9, 0x300

    .line 314
    invoke-static {v1, v9, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v23

    .line 315
    const v7, 0x243398

    const v8, 0x243528

    invoke-static {v0, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v24

    const v0, 0x8370

    add-int v9, v10, v0

    add-int/lit16 v0, v9, 0x120

    invoke-static {v1, v9, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v25

    const v0, 0xb804

    add-int v9, v10, v0

    add-int/lit16 v0, v9, 0x180

    .line 316
    invoke-static {v1, v9, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v26

    .line 317
    const/16 v0, 0x234c

    const/16 v7, 0x2370

    invoke-static {v1, v0, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v27

    invoke-virtual/range {p2 .. p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v28, v0

    check-cast v28, [B

    const/16 v0, 0x23e4

    const/16 v2, 0x23f0

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v29

    const v0, 0xb988

    add-int v9, v10, v0

    add-int/lit8 v0, v9, 0x78

    invoke-static {v1, v9, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v30

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v32

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v33

    .line 310
    move-wide v0, v14

    move-object v15, v6

    move-object/from16 v16, v4

    move-wide/from16 v18, v0

    move-object/from16 v22, v5

    invoke-static/range {v15 .. v34}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->decode([B[B[BJ[B[B[B[B[B[B[B[B[B[B[B[ILjava/util/Map;J)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 301
    :cond_b
    :goto_3
    return-object v3

    .line 298
    :cond_c
    :goto_4
    return-object v3

    .line 296
    :cond_d
    :goto_5
    return-object v3

    .line 294
    :cond_e
    :goto_6
    return-object v3

    .line 293
    :cond_f
    :goto_7
    return-object v3

    .line 318
    :catch_0
    move-exception v0

    return-object v3

    .line 291
    :cond_10
    :goto_8
    return-object v3
.end method

.method private static digest([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static drawGroup(I)I
    .locals 2

    .line 237
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    and-int/lit8 v0, p0, 0x8

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 238
    :goto_0
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, -0x1

    :cond_2
    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_3

    add-int/lit8 v0, v0, 0x1

    .line 239
    :cond_3
    return v0
.end method

.method private static drawPriority(I)I
    .locals 2

    .line 241
    and-int/lit8 v0, p0, 0x8

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    and-int/2addr p0, v1

    if-eqz p0, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    :goto_0
    return v1
.end method

.method private static drawSum([BI)I
    .locals 1

    .line 243
    mul-int/lit8 p1, p1, 0x34

    add-int/lit8 p1, p1, 0x44

    add-int/lit8 v0, p1, 0xe

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v0

    shr-int/lit8 v0, v0, 0x4

    add-int/lit8 p1, p1, 0x10

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result p0

    shr-int/lit8 p0, p0, 0x4

    add-int/2addr v0, p0

    return v0
.end method

.method private static effectiveSprite([BJI)I
    .locals 4

    .line 225
    const/16 v0, 0x64

    if-ltz p3, :cond_0

    if-ge p3, v0, :cond_0

    mul-int/lit8 v1, p3, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    return p3

    .line 227
    :cond_0
    const/16 v1, 0x2d

    if-ne p3, v1, :cond_1

    const/16 p3, 0x184

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v2

    cmp-long p3, v2, p1

    if-nez p3, :cond_1

    return v1

    .line 228
    :cond_1
    const/4 p3, 0x0

    :goto_0
    if-ge p3, v0, :cond_3

    mul-int/lit8 v1, p3, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_2

    return p3

    :cond_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 229
    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method private entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 1

    .line 76
    const-string v0, "Entering area"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method

.method private static ewram(JI)Z
    .locals 4

    .line 67
    const-wide/16 v0, 0x3

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x2040000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static half([BI)I
    .locals 0

    .line 63
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->half([BI)I

    move-result p0

    return p0
.end method

.method private static header([B)Z
    .locals 5

    .line 70
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/16 v2, 0x1e

    if-ne v1, v2, :cond_0

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v3, 0xc

    invoke-direct {v1, p0, v0, v3, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 71
    const-string v2, "FF1&2DAWNOFS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x4

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v3, v2, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 72
    const-string v2, "BFFE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    aget-byte v1, p0, v1

    const/16 v2, -0x6a

    if-ne v1, v2, :cond_0

    const/16 v1, 0x1c

    aget-byte p0, p0, v1

    if-nez p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 70
    :goto_0
    return v0
.end method

.method private static integer([BI)I
    .locals 0

    .line 65
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result p0

    return p0
.end method

.method private static isSecond([B)Z
    .locals 4

    .line 69
    const/4 v0, 0x4

    aget-byte v0, p0, v0

    if-nez v0, :cond_0

    const/16 v0, 0x8

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v0

    const-wide/32 v2, 0x8edc468

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$canvasRanks$0([B[ILjava/lang/Integer;Ljava/lang/Integer;)I
    .locals 2

    .line 278
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    mul-int/lit8 v0, v0, 0x34

    add-int/lit8 v0, v0, 0x44

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/lit8 v1, v1, 0x34

    add-int/lit8 v1, v1, 0x44

    .line 279
    add-int/lit8 v1, v1, 0x2d

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawPriority(I)I

    move-result v1

    add-int/lit8 v0, v0, 0x2d

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->drawPriority(I)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    .line 280
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    aget p0, p1, p0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    aget p1, p1, p2

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    :goto_0
    return p0
.end method

.method private request(Ljava/util/List;JI)V
    .locals 5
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

    .line 49
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->pair:Ljava/lang/reflect/Constructor;

    int-to-long v2, v0

    add-long/2addr v2, p2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-int v3, p4, v0

    const/16 v4, 0x400

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v0, v0, 0x400

    goto :goto_0

    .line 50
    :cond_0
    return-void
.end method

.method private reset()V
    .locals 2

    .line 77
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->verifiedAt:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->spriteShapes:[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->tsaPointers:[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->resourceTables:[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->records:[B

    return-void
.end method

.method private static rom(J)Z
    .locals 4

    .line 68
    const-wide/16 v0, 0x1

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x9000000

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static sameSpriteResources([B[B[B[B)Z
    .locals 7

    .line 232
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x18

    if-ge v1, v2, :cond_2

    mul-int/lit8 v2, v1, 0xc

    add-int/lit8 v2, v2, 0x8

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v3

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v5

    cmp-long v2, v3, v5

    if-nez v2, :cond_1

    mul-int/lit8 v2, v1, 0x10

    add-int/lit8 v2, v2, 0x5

    aget-byte v3, p2, v2

    aget-byte v2, p3, v2

    if-eq v3, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 233
    :cond_1
    :goto_1
    return v0

    .line 234
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static signed([BI)I
    .locals 0

    .line 64
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result p0

    return p0
.end method

.method private static word([BI)J
    .locals 0

    .line 66
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method private static worldVariant([B)I
    .locals 5

    .line 287
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v1

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result p0

    .line 288
    and-int/lit8 v2, v1, 0x20

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    and-int/lit8 v1, v1, 0x40

    const/4 v4, 0x2

    if-eqz v1, :cond_1

    move v1, v4

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    or-int/2addr v1, v2

    if-eq p0, v3, :cond_2

    if-ne p0, v4, :cond_3

    :cond_2
    const/4 v0, 0x4

    :cond_3
    or-int p0, v1, v0

    return p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 54

    .line 81
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->verifiedAt:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_1

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->verifiedAt:J

    sub-long v8, v14, v8

    const-wide/32 v10, 0x3b9aca00

    cmp-long v0, v8, v10

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 82
    :goto_1
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 83
    const-wide/32 v9, 0x2001f1c

    const/16 v11, 0xc

    invoke-direct {v1, v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v12, 0x200099c

    const/4 v4, 0x4

    invoke-direct {v1, v8, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v12, 0x20032bc

    invoke-direct {v1, v8, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 84
    if-eqz v0, :cond_2

    const-wide/32 v6, 0x80000a0

    const/16 v5, 0x1e

    invoke-direct {v1, v8, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->PATCH:[B

    array-length v5, v5

    const-wide/32 v6, 0x819a324

    invoke-direct {v1, v8, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 85
    :cond_2
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->records:[B

    const/16 v6, 0x120

    if-nez v5, :cond_3

    const-wide/32 v12, 0x824a2a8

    const v5, 0x80f4

    invoke-direct {v1, v8, v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v12, 0x8249540

    const/16 v5, 0xd68

    invoke-direct {v1, v8, v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v12, 0x8247d94

    invoke-direct {v1, v8, v12, v13, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v12, 0x8243398

    const/16 v5, 0x190

    invoke-direct {v1, v8, v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 86
    :cond_3
    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    const/16 v5, 0x1cc

    invoke-static {v12, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v5

    const-wide/16 v12, 0x1c8

    if-eqz v5, :cond_4

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    invoke-direct {v1, v8, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    add-long/2addr v9, v12

    invoke-direct {v1, v8, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 87
    :cond_4
    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    const/16 v5, 0xd0

    invoke-static {v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v7

    if-eqz v7, :cond_5

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    invoke-direct {v1, v8, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 88
    :cond_5
    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const v7, 0x198a0

    invoke-static {v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v7

    const/16 v9, 0x180

    const-wide/32 v24, 0xb804

    const-wide/32 v26, 0x8370

    const-wide/32 v28, 0x15624

    const/16 v10, 0x50

    const-wide/32 v30, 0x14d88

    const/16 v12, 0x24

    if-eqz v7, :cond_6

    .line 89
    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const-wide/16 v34, 0x4

    add-long v5, v5, v34

    invoke-direct {v1, v8, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v5, v5, v30

    invoke-direct {v1, v8, v5, v6, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 90
    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v5, v5, v28

    invoke-direct {v1, v8, v5, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v5, v5, v26

    const/16 v7, 0x120

    invoke-direct {v1, v8, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 91
    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const-wide/32 v34, 0x8490

    add-long v5, v5, v34

    const/16 v7, 0x300

    invoke-direct {v1, v8, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v5, v5, v24

    invoke-direct {v1, v8, v5, v6, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 93
    :cond_6
    const/16 v5, 0x524

    const-wide/32 v6, 0x20029a4

    invoke-direct {v1, v8, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v6, 0x200234c

    invoke-direct {v1, v8, v6, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v5, 0x20023e4

    invoke-direct {v1, v8, v5, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v5, 0x5000200

    const/16 v7, 0x200

    invoke-direct {v1, v8, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 94
    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v5

    const-wide/32 v6, 0x2001f1c

    invoke-static {v5, v6, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 95
    if-nez v8, :cond_7

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 96
    :cond_7
    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->isSecond([B)Z

    move-result v6

    if-nez v6, :cond_a

    .line 97
    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->integer([BI)I

    move-result v0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->reset()V

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->shell([B)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v0, "Title Select"

    goto :goto_2

    :cond_8
    if-ltz v0, :cond_9

    const/16 v4, 0xd4

    if-ge v0, v4, :cond_9

    const-string v0, "Final Fantasy I"

    goto :goto_2

    :cond_9
    const-string v0, "Waiting for Final Fantasy II"

    :goto_2
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 99
    :cond_a
    if-eqz v0, :cond_f

    .line 100
    const-wide/32 v6, 0x80000a0

    const/16 v0, 0x1e

    invoke-static {v5, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->PATCH:[B

    array-length v6, v6

    const-wide/32 v11, 0x819a324

    invoke-static {v5, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 101
    if-eqz v0, :cond_e

    if-nez v6, :cond_b

    goto :goto_4

    .line 102
    :cond_b
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->header([B)Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->PATCH:[B

    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_3

    .line 103
    :cond_c
    iput-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->verifiedAt:J

    goto :goto_5

    .line 102
    :cond_d
    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->reset()V

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 101
    :cond_e
    :goto_4
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 105
    :cond_f
    :goto_5
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->records:[B

    if-nez v0, :cond_15

    const-wide/32 v6, 0x824a2a8

    const v0, 0x80f4

    invoke-static {v5, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 106
    if-nez v0, :cond_10

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 107
    :cond_10
    const-string v6, "ae010d73eb5bd5540cbf0aa54c5991fd7be8d35eb5ea9f5593db83052a04ee63"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->digest([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->reset()V

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 108
    :cond_11
    const-wide/32 v6, 0x8249540

    const/16 v11, 0xd68

    invoke-static {v5, v6, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v11, 0x8247d94

    const/16 v7, 0x120

    invoke-static {v5, v11, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v11

    move-wide/from16 v37, v14

    const-wide/32 v13, 0x20029a4

    const-wide/32 v12, 0x8243398

    const/16 v14, 0x190

    invoke-static {v5, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    .line 109
    if-eqz v6, :cond_14

    if-eqz v11, :cond_14

    if-nez v12, :cond_12

    goto :goto_6

    .line 110
    :cond_12
    const-string v13, "d486b2258a40bea541154fbd37122796c9fd078f4163e87b685baf3155f98566"

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->digest([B)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_13

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->reset()V

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 111
    :cond_13
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->records:[B

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->resourceTables:[B

    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->tsaPointers:[B

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->spriteShapes:[B

    goto :goto_7

    .line 109
    :cond_14
    :goto_6
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 105
    :cond_15
    move-wide/from16 v37, v14

    .line 112
    :goto_7
    const-wide/32 v11, 0x200099c

    invoke-static {v5, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    const-wide/32 v11, 0x20032bc

    invoke-static {v5, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 113
    if-eqz v0, :cond_40

    if-nez v6, :cond_16

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_1b

    .line 114
    :cond_16
    const/4 v11, 0x0

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v12

    const-wide/32 v39, 0x2001f20

    cmp-long v0, v12, v39

    if-eqz v0, :cond_17

    const-string v0, "Waiting for Final Fantasy II gameplay"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v3

    .line 115
    :cond_17
    const/4 v0, 0x0

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v11

    const-wide/16 v13, 0x10

    add-long/2addr v11, v13

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v13

    .line 116
    const/16 v0, 0x1cc

    invoke-static {v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v0

    if-eqz v0, :cond_3f

    const/16 v0, 0xd0

    invoke-static {v13, v14, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v6

    if-nez v6, :cond_18

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_1a

    .line 117
    :cond_18
    move-object v6, v8

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    cmp-long v7, v11, v7

    if-nez v7, :cond_3e

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    cmp-long v7, v13, v7

    if-eqz v7, :cond_19

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_19

    .line 118
    :cond_19
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    invoke-static {v5, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    const/16 v0, 0xd0

    invoke-static {v5, v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    iget-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    const-wide/16 v13, 0x1c8

    add-long/2addr v11, v13

    invoke-static {v5, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v11

    .line 119
    if-eqz v7, :cond_3d

    if-eqz v8, :cond_3d

    if-nez v11, :cond_1a

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_18

    .line 120
    :cond_1a
    const/16 v12, 0xc4

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v12

    .line 121
    const v14, 0x198a0

    invoke-static {v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v14

    if-eqz v14, :cond_3c

    const/4 v14, 0x0

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v39

    cmp-long v7, v39, v12

    if-eqz v7, :cond_1b

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_17

    .line 122
    :cond_1b
    iget-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    cmp-long v7, v12, v14

    if-eqz v7, :cond_1c

    iput-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 123
    :cond_1c
    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const-wide/16 v14, 0x4

    add-long/2addr v12, v14

    invoke-static {v5, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v13, v13, v30

    invoke-static {v5, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v13

    .line 124
    iget-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v14, v14, v28

    const/16 v7, 0x24

    invoke-static {v5, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const-wide/32 v40, 0x8490

    add-long v3, v3, v40

    const/16 v7, 0x300

    invoke-static {v5, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 125
    const/16 v4, 0x524

    move-object/from16 v41, v11

    const-wide/32 v10, 0x20029a4

    invoke-static {v5, v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    const-wide/32 v10, 0x200234c

    const/16 v7, 0x24

    invoke-static {v5, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v49

    const-wide/32 v10, 0x5000200

    const/16 v7, 0x200

    invoke-static {v5, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v50

    .line 126
    const/16 v7, 0xc

    const-wide/32 v10, 0x20023e4

    invoke-static {v5, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v10, v10, v26

    const/16 v7, 0x120

    invoke-static {v5, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v11

    move-object v10, v8

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v7, v7, v24

    invoke-static {v5, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 127
    if-eqz v12, :cond_3b

    if-eqz v13, :cond_3b

    if-eqz v14, :cond_3b

    if-eqz v3, :cond_3b

    if-eqz v4, :cond_3b

    if-eqz v49, :cond_3b

    if-eqz v50, :cond_3b

    if-eqz v0, :cond_3b

    if-eqz v11, :cond_3b

    if-nez v8, :cond_1d

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_16

    .line 128
    :cond_1d
    const/4 v5, 0x0

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v42

    const-wide/32 v44, 0x8ede010

    cmp-long v5, v42, v44

    if-nez v5, :cond_3a

    const/16 v5, 0x8

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v42

    const-wide/32 v35, 0x20029a4

    cmp-long v5, v42, v35

    if-nez v5, :cond_3a

    const/16 v5, 0xc

    invoke-static {v14, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v42

    move-object v12, v10

    iget-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    const-wide/16 v44, 0x94

    add-long v9, v9, v44

    cmp-long v7, v42, v9

    if-eqz v7, :cond_1e

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_15

    .line 129
    :cond_1e
    const/16 v7, 0x2e

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v9

    .line 130
    const/16 v7, 0x189

    if-ge v9, v7, :cond_39

    const/16 v7, 0x20

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v7

    if-ne v7, v9, :cond_39

    const/16 v7, 0x94

    invoke-static {v12, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v7

    if-eq v7, v9, :cond_1f

    move-object v3, v1

    move-object v1, v2

    goto/16 :goto_14

    .line 131
    :cond_1f
    move-object/from16 v7, v41

    const/4 v10, 0x0

    move-object/from16 v41, v6

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v5

    const/16 v7, 0x20

    invoke-static {v14, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v46

    .line 132
    if-eqz v9, :cond_20

    const/16 v7, 0x1f

    aget-byte v7, v14, v7

    if-eqz v7, :cond_20

    const/16 v43, 0x1

    goto :goto_8

    :cond_20
    const/16 v43, 0x0

    .line 133
    :goto_8
    if-eqz v43, :cond_21

    const-wide/16 v16, 0x0

    cmp-long v7, v46, v16

    if-eqz v7, :cond_21

    const/16 v7, 0x120

    invoke-static {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->ewram(JI)Z

    move-result v10

    if-nez v10, :cond_21

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 134
    :cond_21
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->doorProbes:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v7, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v15, v7

    check-cast v15, [I

    .line 135
    if-eqz v43, :cond_22

    const-wide/16 v17, 0x0

    cmp-long v7, v46, v17

    if-eqz v7, :cond_22

    const/16 v7, 0x120

    invoke-direct {v1, v10, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 136
    :cond_22
    if-nez v9, :cond_23

    move-object/from16 v34, v8

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const-wide/32 v51, 0xb988

    add-long v7, v7, v51

    move-object/from16 v51, v3

    const/16 v3, 0x78

    invoke-direct {v1, v10, v7, v8, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    goto :goto_9

    :cond_23
    move-object/from16 v51, v3

    move-object/from16 v34, v8

    .line 137
    :goto_9
    if-eqz v15, :cond_24

    array-length v3, v15

    const/4 v7, 0x0

    :goto_a
    if-ge v7, v3, :cond_24

    aget v8, v15, v7

    move/from16 v53, v3

    move-object/from16 v52, v4

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    invoke-static {v3, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->cellAddress(JI)J

    move-result-wide v3

    const/4 v8, 0x2

    invoke-direct {v1, v10, v3, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, v52

    move/from16 v3, v53

    goto :goto_a

    :cond_24
    move-object/from16 v52, v4

    .line 138
    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v3, v3, v26

    const/16 v7, 0x120

    invoke-direct {v1, v10, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v3, v3, v24

    const/16 v8, 0x180

    invoke-direct {v1, v10, v3, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 139
    const-wide/32 v3, 0x2001f1c

    const/16 v7, 0xc

    invoke-direct {v1, v10, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0x20032bc

    const/4 v7, 0x4

    invoke-direct {v1, v10, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 140
    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    invoke-direct {v1, v10, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    const-wide/16 v32, 0x1c8

    add-long v3, v3, v32

    invoke-direct {v1, v10, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    move-object v3, v15

    move v4, v9

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    add-long v8, v8, v44

    const/16 v7, 0x3c

    invoke-direct {v1, v10, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v7, v7, v28

    const/16 v9, 0x24

    invoke-direct {v1, v10, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 141
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v7, v7, v30

    const/16 v9, 0x50

    invoke-direct {v1, v10, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x20029c4

    const/4 v9, 0x4

    invoke-direct {v1, v10, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x20023e4

    const/16 v9, 0xc

    invoke-direct {v1, v10, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->request(Ljava/util/List;JI)V

    .line 142
    invoke-direct {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    move-object/from16 v53, v2

    move-object v10, v3

    const-wide/32 v2, 0x2001f1c

    :try_start_1
    invoke-static {v8, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    .line 143
    move-object v3, v10

    const/4 v7, 0x4

    const-wide/32 v9, 0x20032bc

    invoke-static {v8, v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v9

    move-object v10, v8

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    const/4 v15, 0x4

    invoke-static {v10, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    move-object/from16 v20, v3

    move/from16 v16, v4

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    add-long v3, v3, v44

    const/16 v7, 0x3c

    invoke-static {v10, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 144
    move-object v4, v14

    iget-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    const-wide/16 v21, 0x1c8

    add-long v14, v14, v21

    const/4 v7, 0x4

    invoke-static {v10, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    move-wide/from16 v21, v5

    move-object v6, v4

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v4, v4, v26

    const/16 v7, 0x120

    invoke-static {v10, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4

    move-object v5, v8

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v7, v7, v24

    const/16 v15, 0x180

    invoke-static {v10, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 145
    move-object v8, v12

    move-object/from16 v24, v13

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v12, v12, v28

    const/16 v15, 0x24

    invoke-static {v10, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    move-object v13, v6

    move-object/from16 v25, v7

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    add-long v6, v6, v30

    const/16 v15, 0x50

    invoke-static {v10, v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 146
    move-object/from16 v26, v8

    const-wide/32 v7, 0x20029c4

    const/4 v15, 0x4

    invoke-static {v10, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5

    move-object/from16 v23, v0

    const-wide/32 v0, 0x20023e4

    const/16 v8, 0xc

    :try_start_2
    invoke-static {v10, v0, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 147
    if-eqz v2, :cond_38

    if-eqz v9, :cond_38

    if-eqz v5, :cond_38

    if-eqz v3, :cond_38

    if-eqz v12, :cond_38

    if-eqz v6, :cond_38

    if-eqz v7, :cond_38

    if-eqz v0, :cond_38

    if-eqz v14, :cond_38

    if-eqz v4, :cond_38

    if-nez v25, :cond_25

    move-object/from16 v3, p0

    goto/16 :goto_12

    .line 148
    :cond_25
    move-object/from16 v1, v41

    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_37

    move-object/from16 v1, v23

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_37

    move-object/from16 v2, v25

    move-object/from16 v0, v34

    invoke-static {v11, v4, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->sameSpriteResources([B[B[B[B)Z

    move-result v2

    if-eqz v2, :cond_37

    const/16 v2, 0x2c

    aget-byte v2, v24, v2

    const/16 v4, 0x2c

    aget-byte v4, v6, v4

    if-ne v2, v4, :cond_37

    .line 149
    const/16 v2, 0x34

    const/16 v4, 0x44

    move-object/from16 v8, v24

    invoke-static {v8, v2, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    const/16 v4, 0x34

    const/16 v15, 0x44

    invoke-static {v6, v4, v15}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v2, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_36

    const/4 v2, 0x0

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v24
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    move-object/from16 v15, p0

    move-object v4, v3

    :try_start_3
    iget-wide v2, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    cmp-long v2, v24, v2

    if-nez v2, :cond_35

    const/4 v2, 0x0

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v24

    iget-wide v2, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    cmp-long v2, v24, v2

    if-nez v2, :cond_35

    .line 150
    const/4 v2, 0x0

    invoke-static {v14, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v24

    cmp-long v2, v24, v21

    if-nez v2, :cond_34

    const/16 v2, 0x1f

    aget-byte v2, v12, v2

    const/16 v3, 0x1f

    aget-byte v3, v13, v3

    if-ne v2, v3, :cond_34

    const/16 v2, 0x20

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v2

    cmp-long v2, v2, v46

    if-nez v2, :cond_34

    .line 151
    const/16 v2, 0x8

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v2

    const-wide/32 v13, 0x20029a4

    cmp-long v2, v2, v13

    if-nez v2, :cond_33

    const/16 v2, 0xc

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v2

    iget-wide v12, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    add-long v12, v12, v44

    cmp-long v2, v2, v12

    if-nez v2, :cond_33

    .line 152
    const/4 v2, 0x0

    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v3

    move/from16 v5, v16

    if-ne v3, v5, :cond_32

    const/16 v3, 0x2e

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v3

    if-ne v3, v5, :cond_32

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v3

    if-ne v3, v5, :cond_32

    .line 153
    const/16 v2, 0x30

    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->word([BI)J

    move-result-wide v2

    iget-wide v6, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    cmp-long v2, v2, v6

    if-nez v2, :cond_31

    .line 154
    const/4 v2, 0x4

    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v2

    const/16 v3, 0x98

    move-object/from16 v6, v26

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v3

    if-ne v2, v3, :cond_30

    const/4 v2, 0x6

    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v2

    const/16 v3, 0x9a

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v3

    if-eq v2, v3, :cond_26

    move-object v3, v15

    goto/16 :goto_11

    .line 155
    :cond_26
    if-nez v5, :cond_27

    iget-wide v2, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const-wide/32 v12, 0xb988

    add-long/2addr v2, v12

    const/16 v4, 0x78

    invoke-static {v10, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v2

    goto :goto_b

    :cond_27
    const/4 v2, 0x0

    new-array v3, v2, [B
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-object v2, v3

    .line 156
    :goto_b
    if-nez v2, :cond_28

    move-object/from16 v3, v53

    :try_start_4
    iput-object v3, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 169
    :catch_0
    move-exception v0

    move-object v1, v3

    move-object v3, v15

    goto/16 :goto_1c

    .line 157
    :cond_28
    move-object/from16 v3, v53

    if-eqz v43, :cond_29

    const-wide/16 v12, 0x0

    cmp-long v4, v46, v12

    if-eqz v4, :cond_29

    move-wide/from16 v12, v21

    const/16 v4, 0x120

    invoke-static {v10, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object/from16 v48, v4

    goto :goto_c

    :cond_29
    move-wide/from16 v12, v21

    const/4 v4, 0x0

    :try_start_5
    new-array v7, v4, [B
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    move-object/from16 v48, v7

    .line 158
    :goto_c
    if-nez v48, :cond_2a

    :try_start_6
    iput-object v3, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    const/4 v1, 0x0

    return-object v1

    .line 159
    :cond_2a
    if-nez v5, :cond_2b

    const/16 v21, 0x0

    goto :goto_d

    :cond_2b
    move-object/from16 v42, v52

    move-wide/from16 v44, v46

    move-wide/from16 v46, v12

    :try_start_7
    invoke-static/range {v42 .. v48}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->canvasRanks([BZJJ[B)[I

    move-result-object v4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    move-object/from16 v21, v4

    .line 160
    :goto_d
    if-eqz v5, :cond_2c

    if-nez v21, :cond_2c

    :try_start_8
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    return-object v0

    .line 161
    :cond_2c
    :try_start_9
    new-instance v14, Ljava/util/LinkedHashMap;

    invoke-direct {v14}, Ljava/util/LinkedHashMap;-><init>()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    .line 162
    if-eqz v20, :cond_2e

    move-object/from16 v7, v20

    :try_start_a
    array-length v4, v7

    const/4 v5, 0x0

    :goto_e
    if-ge v5, v4, :cond_2e

    aget v9, v7, v5

    .line 163
    iget-wide v12, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    invoke-static {v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->cellAddress(JI)J

    move-result-wide v12

    move-object/from16 v34, v0

    const/4 v0, 0x2

    invoke-static {v10, v12, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 164
    if-nez v0, :cond_2d

    iput-object v3, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 165
    :cond_2d
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v12, 0x0

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->half([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v14, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    .line 162
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v34

    goto :goto_e

    :cond_2e
    move-object/from16 v34, v0

    .line 167
    :try_start_b
    iget-object v4, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->records:[B

    iget-object v5, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->resourceTables:[B

    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->tsaPointers:[B

    iget-wide v9, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    const/16 v7, 0x94

    const/16 v12, 0xd0

    invoke-static {v6, v7, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v12

    iget-object v13, v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->spriteShapes:[B
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    move-object/from16 v16, v52

    move-object v6, v0

    move-object v0, v8

    move-object/from16 v17, v34

    move-wide v7, v9

    move-object v9, v12

    move-object v10, v0

    move-object v0, v11

    move-object/from16 v11, v16

    move-object/from16 v12, v51

    move-object/from16 v24, v14

    move-wide/from16 v22, v37

    move-object v14, v0

    move-object/from16 v53, v3

    move-object v3, v15

    move-object/from16 v15, v17

    move-object/from16 v16, v49

    move-object/from16 v17, v50

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    move-object/from16 v20, v21

    move-object/from16 v21, v24

    :try_start_c
    invoke-static/range {v4 .. v23}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->decode([B[B[BJ[B[B[B[B[B[B[B[B[B[B[B[ILjava/util/Map;J)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    .line 168
    if-nez v0, :cond_2f

    const-string v1, "Entering area"

    goto :goto_f

    :cond_2f
    const-string v1, "Live"

    :goto_f
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    return-object v0

    .line 169
    :catch_1
    move-exception v0

    move-object/from16 v53, v3

    goto :goto_10

    .line 154
    :cond_30
    move-object v3, v15

    goto :goto_11

    .line 153
    :cond_31
    move-object v3, v15

    goto :goto_11

    .line 152
    :cond_32
    move-object v3, v15

    goto :goto_11

    .line 151
    :cond_33
    move-object v3, v15

    goto :goto_11

    .line 150
    :cond_34
    move-object v3, v15

    goto :goto_11

    .line 149
    :cond_35
    move-object v3, v15

    goto :goto_11

    .line 169
    :catch_2
    move-exception v0

    :goto_10
    move-object v3, v15

    goto :goto_13

    .line 149
    :cond_36
    move-object/from16 v3, p0

    goto :goto_11

    .line 148
    :cond_37
    move-object/from16 v3, p0

    .line 154
    :goto_11
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    return-object v0

    .line 169
    :catch_3
    move-exception v0

    goto :goto_13

    .line 147
    :cond_38
    move-object/from16 v3, p0

    :goto_12
    move-object/from16 v1, v53

    :try_start_d
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 169
    :catch_4
    move-exception v0

    move-object/from16 v3, p0

    goto :goto_13

    :catch_5
    move-exception v0

    move-object v3, v1

    :goto_13
    move-object/from16 v1, v53

    goto :goto_1c

    .line 130
    :cond_39
    move-object v3, v1

    move-object v1, v2

    :goto_14
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 128
    :cond_3a
    move-object v3, v1

    move-object v1, v2

    :goto_15
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 127
    :cond_3b
    move-object v3, v1

    move-object v1, v2

    :goto_16
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 121
    :cond_3c
    move-object v3, v1

    move-object v1, v2

    :goto_17
    const-wide/16 v4, 0x0

    iput-wide v4, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 119
    :cond_3d
    move-object v3, v1

    move-object v1, v2

    :goto_18
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 117
    :cond_3e
    move-object v3, v1

    move-object v1, v2

    :goto_19
    iput-wide v11, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->gameRoot:J

    iput-wide v13, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->context:J

    const-wide/16 v4, 0x0

    iput-wide v4, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->fieldRoot:J

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->entering()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    return-object v0

    .line 116
    :cond_3f
    move-object v3, v1

    move-object v1, v2

    :goto_1a
    const-string v0, "Waiting for Final Fantasy II gameplay"

    iput-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 113
    :cond_40
    move-object v3, v1

    move-object v1, v2

    :goto_1b
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6

    const/4 v1, 0x0

    return-object v1

    .line 169
    :catch_6
    move-exception v0

    goto :goto_1c

    :catch_7
    move-exception v0

    move-object v3, v1

    move-object v1, v2

    :goto_1c
    iput-object v1, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1
.end method

.method public setDoorProbes(Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[I>;)V"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 39
    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 40
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v4, 0x189

    if-ge v2, v4, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 41
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    array-length v4, v2

    const/16 v5, 0x100

    const/4 v6, 0x0

    if-gt v4, v5, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v6

    .line 42
    :goto_1
    array-length v5, v2

    move v7, v6

    :goto_2
    if-ge v7, v5, :cond_5

    aget v8, v2, v7

    if-ltz v8, :cond_3

    ushr-int/lit8 v9, v8, 0xc

    if-gt v9, v3, :cond_3

    and-int/lit16 v8, v8, 0xfff

    const/16 v9, 0x900

    if-lt v8, v9, :cond_4

    :cond_3
    move v4, v6

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 43
    :cond_5
    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    :cond_6
    goto :goto_0

    .line 45
    :cond_7
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->doorProbes:Ljava/util/Map;

    .line 46
    return-void
.end method
