.class public final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;
.super Ljava/lang/Object;
.source "DawnOfSoulsState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;,
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;,
        Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;
    }
.end annotation


# static fields
.field private static final ACTORS_SIZE:I = 0x1a24

.field private static final ACTOR_COUNT:I = 0x26

.field private static final ACTOR_OFFSET:I = 0x90ec

.field private static final ACTOR_SIZE:I = 0xac

.field public static final MAP_COUNT:I = 0xd4

.field private static final MAP_TABLE:J = 0x821f274L

.field private static final PATCH:[B

.field private static final PLAYER_OFFSET:I = 0x9050

.field private static final SCENE_OFFSET:I = 0xbe0

.field private static final STATE:J = 0x2001f1cL

.field private static final STATE_SIZE:I = 0x198

.field private static final TABLE_SHA256:Ljava/lang/String; = "272135950ad468a1f0b9fcd2eef944bd5fd337e81618b9c8dd8723401f7e7c88"


# instance fields
.field private final client:Ljava/lang/Object;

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

.field public volatile status:Ljava/lang/String;

.field private verified:Z

.field private verifiedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->PATCH:[B

    return-void

    :array_0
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

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-string v0, "Waiting for Final Fantasy I"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    .line 32
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->client:Ljava/lang/Object;

    .line 33
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->pair:Ljava/lang/reflect/Constructor;

    .line 34
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->read:Ljava/lang/reflect/Method;

    .line 35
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

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->client:Ljava/lang/Object;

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

    .line 43
    new-array v0, p3, [B

    .line 44
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    .line 45
    int-to-long v3, v2

    add-long/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    sub-int v4, p3, v2

    const/16 v5, 0x400

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 46
    if-eqz v3, :cond_1

    array-length v5, v3

    if-eq v5, v4, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    invoke-static {v3, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    .line 46
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_2
    return-object v0
.end method

.method private static decode([B[B[B[BJJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 45

    .line 191
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v6

    .line 192
    const/4 v4, 0x0

    if-ltz v6, :cond_12

    const/16 v5, 0xd4

    if-ge v6, v5, :cond_12

    const/16 v5, 0xc

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v7

    if-eq v7, v6, :cond_0

    move-object v0, v4

    goto/16 :goto_9

    .line 193
    :cond_0
    mul-int/lit8 v7, v6, 0x20

    .line 194
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v16

    const/16 v8, 0x18

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v14

    .line 195
    add-int/lit8 v9, v7, 0x4

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v9

    const/16 v10, 0x20

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v10

    const/16 v11, 0x24

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v11

    .line 196
    invoke-static/range {v16 .. v17}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->rom(J)Z

    move-result v12

    if-eqz v12, :cond_11

    const/16 v12, 0x14

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v12

    cmp-long v12, v12, v16

    if-nez v12, :cond_11

    const/16 v12, 0x8

    invoke-static {v14, v15, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ewram(JI)Z

    move-result v13

    if-eqz v13, :cond_11

    .line 197
    const/16 v13, 0x28

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v18

    const-wide/16 v20, 0x8

    add-long v20, v14, v20

    cmp-long v13, v18, v20

    if-nez v13, :cond_11

    if-ltz v9, :cond_11

    const/16 v13, 0x3c

    if-ge v9, v13, :cond_11

    add-int/2addr v7, v12

    .line 198
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    const/16 v7, 0x30

    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v8

    if-ne v0, v8, :cond_11

    const/4 v0, 0x1

    if-lt v10, v0, :cond_11

    if-lt v11, v0, :cond_11

    const/16 v8, 0x200

    if-gt v10, v8, :cond_11

    if-le v11, v8, :cond_1

    goto/16 :goto_8

    .line 200
    :cond_1
    mul-int v8, v10, v11

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v12

    invoke-static {v14, v15, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ewram(JI)Z

    move-result v8

    if-nez v8, :cond_2

    return-object v4

    .line 201
    :cond_2
    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v8

    const/16 v5, 0xe

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v5

    const/16 v12, 0x10

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v32

    .line 202
    if-ltz v8, :cond_10

    if-ltz v5, :cond_10

    mul-int/2addr v10, v12

    if-ge v8, v10, :cond_10

    mul-int/2addr v11, v12

    if-lt v5, v11, :cond_3

    goto/16 :goto_7

    .line 203
    :cond_3
    const/16 v19, 0x88

    aget-byte v4, v3, v19

    and-int/lit16 v4, v4, 0xff

    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v19

    const/4 v13, 0x3

    and-int/lit8 v19, v19, 0x3

    const/16 v18, 0x18

    shl-int/lit8 v19, v19, 0x18

    or-int v25, v4, v19

    const/4 v4, 0x0

    aget-byte v13, v3, v4

    and-int/lit16 v13, v13, 0xff

    .line 204
    const/16 v4, 0x1c

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v26

    .line 205
    nop

    .line 206
    and-int/lit8 v4, v25, 0x1

    const/16 v12, 0x78

    if-eqz v4, :cond_4

    invoke-static/range {v26 .. v27}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->rom(J)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 209
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    .line 210
    const/16 v0, 0x34

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v0

    add-int/lit8 v29, v0, -0x78

    const/16 v0, 0x36

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v0

    add-int/lit8 v30, v0, -0x50

    const/16 v20, -0x1

    const/16 v28, 0x1

    move-object/from16 v19, v4

    move/from16 v21, v13

    move/from16 v22, v8

    move/from16 v23, v5

    move/from16 v24, v32

    invoke-direct/range {v19 .. v30}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;-><init>(IIIIIIJZII)V

    goto :goto_0

    .line 211
    :cond_4
    const/4 v4, 0x0

    :goto_0
    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    const/4 v13, 0x1

    if-eq v0, v13, :cond_5

    const/16 v24, 0x18

    goto :goto_1

    :cond_5
    const/16 v0, 0x10

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v13

    if-nez v13, :cond_6

    const/16 v24, 0x10

    goto :goto_1

    :cond_6
    const/16 v24, 0x8

    .line 212
    :goto_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 213
    const/4 v13, 0x0

    :goto_2
    const/16 v12, 0x26

    if-ge v13, v12, :cond_b

    .line 214
    mul-int/lit16 v12, v13, 0xac

    add-int/lit16 v12, v12, 0x9c

    .line 215
    add-int/lit16 v7, v12, 0x88

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->half([BI)I

    move-result v7

    .line 216
    move/from16 v21, v5

    add-int/lit8 v5, v12, 0x1c

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v40

    .line 218
    and-int/lit8 v5, v7, 0x3

    move/from16 v25, v8

    const/4 v8, 0x3

    if-ne v5, v8, :cond_a

    and-int v5, v7, v24

    if-eqz v5, :cond_a

    invoke-static/range {v40 .. v41}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->rom(J)Z

    move-result v5

    if-nez v5, :cond_7

    move/from16 v31, v9

    move-wide/from16 v26, v14

    const/16 v18, 0x18

    goto :goto_3

    .line 219
    :cond_7
    mul-int/lit8 v5, v13, 0x8

    add-int/lit8 v8, v5, 0x28

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v8

    move-wide/from16 v26, v14

    add-int/lit8 v14, v5, 0x2a

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v14

    .line 220
    if-ltz v8, :cond_9

    if-ltz v14, :cond_9

    if-ge v8, v10, :cond_9

    if-lt v14, v11, :cond_8

    move/from16 v31, v9

    const/16 v18, 0x18

    goto :goto_3

    .line 221
    :cond_8
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    move/from16 v31, v9

    aget-byte v9, v3, v12

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v5, v5, 0x2c

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v38

    add-int/lit8 v5, v12, 0x3c

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v5

    const/16 v22, 0x3

    and-int/lit8 v5, v5, 0x3

    const/16 v18, 0x18

    shl-int/lit8 v5, v5, 0x18

    or-int v39, v7, v5

    add-int/lit8 v5, v12, 0x64

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v43

    add-int/lit8 v12, v12, 0x66

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v5

    add-int/lit8 v44, v5, -0x3

    const/16 v42, 0x0

    move-object/from16 v33, v15

    move/from16 v34, v13

    move/from16 v35, v9

    move/from16 v36, v8

    move/from16 v37, v14

    invoke-direct/range {v33 .. v44}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;-><init>(IIIIIIJZII)V

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 220
    :cond_9
    move/from16 v31, v9

    const/16 v18, 0x18

    goto :goto_3

    .line 218
    :cond_a
    move/from16 v31, v9

    move-wide/from16 v26, v14

    const/16 v18, 0x18

    .line 213
    :goto_3
    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v21

    move/from16 v8, v25

    move-wide/from16 v14, v26

    move/from16 v9, v31

    const/16 v7, 0x30

    const/16 v12, 0x78

    goto/16 :goto_2

    .line 223
    :cond_b
    move/from16 v21, v5

    move/from16 v25, v8

    move/from16 v31, v9

    move-wide/from16 v26, v14

    invoke-static {v3, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->drawRanks([BLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;)[I

    move-result-object v5

    if-nez v5, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 224
    :cond_c
    if-eqz v4, :cond_d

    const/4 v7, 0x0

    aget v8, v5, v7

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ordered(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;I)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    move-result-object v4

    goto :goto_4

    :cond_d
    const/4 v7, 0x0

    .line 225
    :goto_4
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->slot:I

    const/4 v13, 0x1

    add-int/2addr v12, v13

    aget v12, v5, v12

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ordered(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;I)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 226
    :cond_e
    const/4 v13, 0x1

    const/16 v0, 0x30

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    if-ne v0, v13, :cond_f

    const/16 v0, 0x10

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    if-ne v0, v13, :cond_f

    goto :goto_6

    :cond_f
    move v13, v7

    .line 227
    :goto_6
    const/16 v0, 0x158

    const/16 v2, 0x178

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v22

    .line 228
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move/from16 v12, v21

    move-object v5, v0

    .line 229
    invoke-static {v8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v20

    const/16 v7, 0x198

    invoke-static {v1, v2, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v23

    const/16 v1, 0x74

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v1

    const/16 v2, 0x76

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v2

    const/16 v7, 0x78

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v7

    const/16 v8, 0x7a

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->signedHalf([BI)I

    move-result v8

    filled-new-array {v1, v2, v7, v8}, [I

    move-result-object v28

    const/16 v1, 0x3c

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v1

    const/4 v2, 0x3

    and-int/lit8 v29, v1, 0x3

    const/16 v30, 0x0

    move v7, v10

    move/from16 v1, v25

    move v8, v11

    move/from16 v9, v31

    move v10, v13

    move v11, v1

    move/from16 v13, v32

    move-wide/from16 v1, v26

    move-wide/from16 v14, p4

    move-wide/from16 v18, v1

    move-object/from16 v21, v4

    move-wide/from16 v25, p6

    move-object/from16 v27, p8

    invoke-direct/range {v5 .. v30}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;-><init>(IIIIZIIIJJJLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B[BIJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;[IILcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$1;)V

    .line 228
    return-object v0

    .line 202
    :cond_10
    :goto_7
    const/4 v0, 0x0

    return-object v0

    .line 199
    :cond_11
    :goto_8
    const/4 v0, 0x0

    return-object v0

    .line 192
    :cond_12
    move-object v0, v4

    :goto_9
    return-object v0
.end method

.method public static decodeCaptured([B[B)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 13

    .line 234
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    array-length v1, p0

    const v2, 0x220cf4

    if-lt v1, v2, :cond_6

    array-length v1, p1

    const/16 v3, 0x20b4

    if-ge v1, v3, :cond_0

    goto/16 :goto_2

    .line 236
    :cond_0
    const/16 v1, 0xa0

    const/16 v4, 0xbe

    :try_start_0
    invoke-static {p0, v1, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->header([B)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->PATCH:[B

    array-length v1, v1

    const v4, 0x19a324

    add-int/2addr v1, v4

    .line 237
    invoke-static {p0, v4, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->PATCH:[B

    invoke-static {v1, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 238
    :cond_1
    const/16 v1, 0x1f1c

    invoke-static {p1, v1, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    .line 239
    const/4 v1, 0x0

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v3

    const-wide/16 v6, 0x10

    add-long v8, v3, v6

    .line 240
    const v1, 0xaa74

    invoke-static {v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ewram(JI)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    .line 241
    :cond_2
    const-wide/32 v3, 0x2000000

    sub-long v6, v8, v3

    long-to-int v1, v6

    .line 242
    const v6, 0x90ec

    add-int/2addr v6, v1

    add-int/lit16 v6, v6, 0x1988

    array-length v7, p1

    if-le v6, v7, :cond_3

    return-object v0

    .line 243
    :cond_3
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->NONE:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    .line 244
    const/4 v7, 0x4

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v7

    const/16 v10, 0x87

    if-lt v7, v10, :cond_4

    array-length v7, p1

    const/16 v10, 0x24b9

    if-le v7, v10, :cond_4

    .line 245
    add-int/lit16 v7, v1, 0x768

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v10

    .line 246
    sub-long v3, v10, v3

    long-to-int v3, v3

    .line 247
    const/4 v4, 0x6

    invoke-static {v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ewram(JI)Z

    move-result v4

    if-eqz v4, :cond_4

    add-int/lit8 v4, v3, 0x6

    array-length v7, p1

    if-gt v4, v7, :cond_4

    .line 248
    const/16 v6, 0x24b8

    const/16 v7, 0x24ba

    invoke-static {p1, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {p1, v3, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    move-result-object v3

    move-object v12, v3

    goto :goto_0

    .line 250
    :cond_4
    move-object v12, v6

    :goto_0
    const v3, 0x21f274

    invoke-static {p0, v3, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    add-int/lit16 p0, v1, 0xbe0

    add-int/lit8 v2, p0, 0x40

    .line 251
    invoke-static {p1, p0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    const p0, 0x9050

    add-int/2addr v1, p0

    add-int/lit16 p0, v1, 0x1a24

    .line 252
    invoke-static {p1, v1, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    .line 250
    invoke-static/range {v4 .. v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->decode([B[B[B[BJJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 237
    :cond_5
    :goto_1
    return-object v0

    .line 253
    :catch_0
    move-exception p0

    return-object v0

    .line 234
    :cond_6
    :goto_2
    return-object v0
.end method

.method private static digest([B)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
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

    .line 58
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static drawRanks([BLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;)[I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;",
            ")[I"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 166
    :cond_0
    const/4 v2, 0x0

    if-eqz p2, :cond_1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;

    invoke-direct {v3, p2, p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B)V

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->enqueue(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;)Z

    move-result p2

    if-nez p2, :cond_1

    return-object v2

    .line 167
    :cond_1
    nop

    .line 168
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object p2, v2

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    .line 169
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;

    invoke-direct {v4, v3, p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;-><init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B)V

    .line 170
    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->flags:I

    const v5, 0x8000

    and-int/2addr v3, v5

    if-eqz v3, :cond_4

    .line 171
    if-nez p2, :cond_3

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->enqueue(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;)Z

    move-result p2

    if-nez p2, :cond_2

    return-object v2

    :cond_2
    move-object p2, v4

    goto :goto_2

    .line 172
    :cond_3
    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->children:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 173
    :cond_4
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->enqueue(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;)Z

    move-result v3

    if-nez v3, :cond_5

    return-object v2

    .line 174
    :cond_5
    :goto_2
    goto :goto_1

    .line 175
    :cond_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 176
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->nativeCalls(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;Ljava/util/List;)V

    goto :goto_3

    .line 177
    :cond_8
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 181
    const/16 p1, 0x27

    new-array p1, p1, [I

    const/high16 p2, -0x80000000

    invoke-static {p1, p2}, Ljava/util/Arrays;->fill([II)V

    .line 182
    nop

    :goto_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    if-ge v1, p2, :cond_9

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->actor:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->slot:I

    add-int/lit8 p2, p2, 0x1

    aput v1, p1, p2

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 183
    :cond_9
    return-object p1
.end method

.method private static enqueue(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;",
            ">;>;",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;",
            ")Z"
        }
    .end annotation

    .line 155
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->bucket:I

    const/4 v1, 0x0

    if-ltz v0, :cond_2

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->bucket:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_0

    goto :goto_1

    .line 156
    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->bucket:I

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 157
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->key:I

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->key:I

    if-gt v0, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 158
    :cond_1
    invoke-interface {p0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    .line 155
    :cond_2
    :goto_1
    return v1
.end method

.method private static ewram(JI)Z
    .locals 4

    .line 137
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

.method public static half([BI)I
    .locals 1

    .line 140
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static header([B)Z
    .locals 5

    .line 61
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/16 v2, 0x1e

    if-ne v1, v2, :cond_0

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v3, 0xc

    invoke-direct {v1, p0, v0, v3, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 62
    const-string v2, "FF1&2DAWNOFS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x4

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v3, v2, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 63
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

    .line 61
    :goto_0
    return v0
.end method

.method public static integer([BI)I
    .locals 0

    .line 142
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method static synthetic lambda$drawRanks$0(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;)I
    .locals 2

    .line 178
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->actor:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->flags:I

    ushr-int/lit8 v0, v0, 0x18

    and-int/lit8 v0, v0, 0x3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->actor:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->flags:I

    ushr-int/lit8 v1, v1, 0x18

    and-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    .line 179
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->call:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->call:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private static nativeCalls(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;",
            ">;)V"
        }
    .end annotation

    .line 161
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->call:I

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->children:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->nativeCalls(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;Ljava/util/List;)V

    goto :goto_0

    .line 163
    :cond_0
    return-void
.end method

.method private static ordered(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;I)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;
    .locals 15

    .line 186
    move-object v0, p0

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->slot:I

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->spriteId:I

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->x:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->y:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->direction:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->flags:I

    iget-wide v7, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->frameAddress:J

    iget-boolean v9, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->player:Z

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->drawOffsetX:I

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->drawOffsetY:I

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->paletteBank:I

    move-object v0, v14

    move/from16 v13, p1

    invoke-direct/range {v0 .. v13}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;-><init>(IIIIIIJZIIII)V

    return-object v14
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

    .line 39
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    .line 40
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->pair:Ljava/lang/reflect/Constructor;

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

    .line 39
    add-int/lit16 v0, v0, 0x400

    goto :goto_0

    .line 41
    :cond_0
    return-void
.end method

.method private reset()V
    .locals 2

    .line 135
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->verified:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->records:[B

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->verifiedAt:J

    return-void
.end method

.method private static rom(J)Z
    .locals 4

    .line 139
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

.method public static signedHalf([BI)I
    .locals 0

    .line 141
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method public static word([BI)J
    .locals 7

    .line 143
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;
    .locals 26

    .line 69
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    .line 70
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->verified:Z

    if-eqz v0, :cond_1

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->verifiedAt:J

    sub-long v6, v10, v6

    const-wide/32 v8, 0x3b9aca00

    cmp-long v0, v6, v8

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 71
    :goto_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 72
    const-wide/32 v7, 0x819a324

    const/16 v9, 0x1e

    const-wide/32 v12, 0x80000a0

    if-eqz v0, :cond_2

    invoke-direct {v1, v6, v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->PATCH:[B

    array-length v14, v14

    invoke-direct {v1, v6, v7, v8, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 73
    :cond_2
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->records:[B

    const/16 v15, 0x1a80

    const-wide/32 v4, 0x821f274

    if-nez v14, :cond_3

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 74
    :cond_3
    const/16 v14, 0x198

    const-wide/32 v4, 0x2001f1c

    invoke-direct {v1, v6, v4, v5, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 75
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    const-string v4, "Different game"

    if-eqz v0, :cond_8

    .line 77
    :try_start_1
    invoke-static {v6, v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->PATCH:[B

    array-length v5, v5

    invoke-static {v6, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v5

    .line 78
    if-eqz v0, :cond_7

    if-nez v5, :cond_4

    goto :goto_2

    .line 79
    :cond_4
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->header([B)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->reset()V

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 80
    :cond_5
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->PATCH:[B

    invoke-static {v5, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->reset()V

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 81
    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->verified:Z

    iput-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->verifiedAt:J

    goto :goto_3

    .line 78
    :cond_7
    :goto_2
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 83
    :cond_8
    :goto_3
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->records:[B

    if-nez v0, :cond_b

    .line 84
    const-wide/32 v7, 0x821f274

    invoke-static {v6, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 85
    if-nez v0, :cond_9

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 86
    :cond_9
    const-string v5, "272135950ad468a1f0b9fcd2eef944bd5fd337e81618b9c8dd8723401f7e7c88"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->digest([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->reset()V

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 87
    :cond_a
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->records:[B

    .line 89
    :cond_b
    const-wide/32 v4, 0x2001f1c

    invoke-static {v6, v4, v5, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 90
    if-nez v0, :cond_c

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 91
    :cond_c
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;->shell([B)Z

    move-result v4

    if-eqz v4, :cond_d

    const-string v0, "Title Select"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 92
    :cond_d
    const/4 v4, 0x4

    aget-byte v5, v0, v4

    const/16 v6, 0x8

    if-nez v5, :cond_e

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v7

    const-wide/32 v12, 0x8edc468

    cmp-long v5, v7, v12

    if-nez v5, :cond_e

    const-string v0, "Final Fantasy II"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    return-object v3

    .line 93
    :cond_e
    const/4 v5, 0x0

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v7

    const-wide/16 v12, 0x10

    add-long v8, v7, v12

    .line 94
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v5

    .line 95
    const v7, 0xaa74

    invoke-static {v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ewram(JI)Z

    move-result v7

    if-eqz v7, :cond_1d

    if-ltz v5, :cond_1d

    const/16 v7, 0xd4

    if-lt v5, v7, :cond_f

    goto/16 :goto_b

    .line 98
    :cond_f
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 99
    const-wide/16 v12, 0xbe0

    add-long/2addr v12, v8

    const/16 v15, 0x40

    invoke-direct {v1, v7, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 100
    const-wide/32 v17, 0x9050

    add-long v14, v8, v17

    const/16 v3, 0x1a24

    invoke-direct {v1, v7, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 101
    const-wide/16 v22, 0x768

    const/16 v6, 0x87

    if-lt v5, v6, :cond_10

    add-long v3, v8, v22

    const/4 v6, 0x4

    invoke-direct {v1, v7, v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    move-wide/from16 v24, v10

    const/4 v3, 0x2

    const-wide/32 v10, 0x20024b8

    invoke-direct {v1, v7, v10, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    goto :goto_4

    :cond_10
    move-wide/from16 v24, v10

    .line 103
    :goto_4
    const/16 v3, 0x198

    const-wide/32 v10, 0x2001f1c

    invoke-direct {v1, v7, v10, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 104
    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    .line 105
    const/16 v4, 0x40

    invoke-static {v3, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 106
    const/16 v4, 0x1a24

    invoke-static {v3, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 107
    const/16 v4, 0x198

    const-wide/32 v10, 0x2001f1c

    invoke-static {v3, v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v12

    .line 108
    if-eqz v6, :cond_1c

    if-eqz v7, :cond_1c

    if-nez v12, :cond_11

    goto/16 :goto_a

    .line 109
    :cond_11
    const/4 v4, 0x0

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v10

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    cmp-long v4, v10, v13

    const-string v13, "Entering area"

    if-nez v4, :cond_1b

    const/4 v4, 0x4

    :try_start_2
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v10

    if-eq v0, v10, :cond_12

    goto/16 :goto_9

    .line 112
    :cond_12
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->NONE:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    .line 113
    const/16 v4, 0x87

    if-lt v5, v4, :cond_18

    .line 114
    add-long v10, v8, v22

    const/4 v4, 0x4

    invoke-static {v3, v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v14

    move-wide v15, v8

    const/4 v4, 0x2

    const-wide/32 v8, 0x20024b8

    invoke-static {v3, v8, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 115
    if-eqz v14, :cond_17

    if-eqz v3, :cond_17

    const/4 v4, 0x0

    invoke-static {v14, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v8

    const/4 v4, 0x6

    invoke-static {v8, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->ewram(JI)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 116
    move v9, v5

    const/4 v8, 0x0

    invoke-static {v14, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v4

    .line 117
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x6

    invoke-direct {v1, v8, v4, v5, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 118
    const/4 v14, 0x4

    invoke-direct {v1, v8, v10, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    const-wide/32 v6, 0x20024b8

    const/4 v14, 0x2

    invoke-direct {v1, v8, v6, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    move-wide/from16 v18, v15

    const/16 v6, 0x8

    const-wide/32 v14, 0x2001f1c

    invoke-direct {v1, v8, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->request(Ljava/util/List;JI)V

    .line 119
    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v7

    .line 120
    const/4 v8, 0x6

    invoke-static {v7, v4, v5, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v8

    invoke-static {v7, v14, v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v6

    .line 121
    const/4 v14, 0x4

    invoke-static {v7, v10, v11, v14}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v10

    const/4 v11, 0x2

    const-wide/32 v14, 0x20024b8

    invoke-static {v7, v14, v15, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->bytes(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 122
    if-eqz v6, :cond_16

    if-eqz v10, :cond_16

    if-nez v7, :cond_13

    goto :goto_6

    .line 123
    :cond_13
    const/4 v11, 0x0

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v14

    invoke-static {v12, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v20

    cmp-long v11, v14, v20

    if-nez v11, :cond_15

    const/4 v11, 0x4

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v6

    if-ne v6, v9, :cond_15

    .line 124
    const/4 v6, 0x0

    invoke-static {v10, v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->word([BI)J

    move-result-wide v9

    cmp-long v4, v9, v4

    if-nez v4, :cond_15

    invoke-static {v3, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_14

    goto :goto_5

    .line 127
    :cond_14
    if-eqz v8, :cond_19

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    move-result-object v0

    goto :goto_7

    .line 125
    :cond_15
    :goto_5
    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 122
    :cond_16
    :goto_6
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 115
    :cond_17
    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move-wide/from16 v18, v15

    goto :goto_7

    .line 113
    :cond_18
    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move-wide/from16 v18, v8

    .line 130
    :cond_19
    :goto_7
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->records:[B

    move-object v5, v12

    move-object/from16 v6, v22

    move-object/from16 v7, v23

    move-wide/from16 v8, v18

    move-wide/from16 v10, v24

    move-object v12, v0

    invoke-static/range {v4 .. v12}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->decode([B[B[B[BJJLcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;

    move-result-object v0

    .line 131
    if-nez v0, :cond_1a

    goto :goto_8

    :cond_1a
    const-string v13, "Live"

    :goto_8
    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    .line 132
    return-object v0

    .line 110
    :cond_1b
    :goto_9
    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 108
    :cond_1c
    :goto_a
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 96
    :cond_1d
    :goto_b
    const-string v0, "Waiting for Final Fantasy I gameplay"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 133
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
