.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;
.super Ljava/lang/Object;
.source "FinalFantasyIVState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;
    }
.end annotation


# static fields
.field public static final ACTOR_COUNT:I = 0x20

.field public static final ACTOR_SIZE:I = 0x64

.field public static final GAME_POINTER:J = 0x2000400L


# instance fields
.field private cachedGame:J

.field private cachedManager:J

.field private cachedMap:I

.field private cachedScene:J

.field private cachedTarget:I

.field private cachedVramEnd:J

.field private cachedVramStart:J

.field private cachedWorld:I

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

.field private final romCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field public volatile status:Ljava/lang/String;

.field private verified:Z

.field private verifiedAt:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    .line 22
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedMap:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedTarget:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedWorld:I

    .line 25
    const-string v0, "Waiting for Final Fantasy IV"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->client:Ljava/lang/Object;

    .line 29
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->pair:Ljava/lang/reflect/Constructor;

    .line 30
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->read:Ljava/lang/reflect/Method;

    .line 31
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

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->client:Ljava/lang/Object;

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

.method private static coordinate([BI)F
    .locals 1

    .line 60
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->signedHalf([BI)I

    move-result v0

    int-to-float v0, v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x47800000    # 65536.0f

    div-float/2addr p0, p1

    add-float/2addr v0, p0

    return v0
.end method

.method private static decode(Ljava/util/Map;JJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;
    .locals 64
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JJ)",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;"
        }
    .end annotation

    .line 176
    move-object/from16 v0, p0

    move-wide/from16 v2, p1

    const-wide/16 v4, 0x7614

    add-long/2addr v4, v2

    const/16 v1, 0xc0

    invoke-static {v0, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v4

    const/16 v1, 0x44c

    invoke-static {v0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 177
    if-eqz v4, :cond_28

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_21

    .line 178
    :cond_0
    const/16 v6, 0x8

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v9

    const/16 v10, 0x54

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v10

    const/16 v11, 0x56

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v11

    .line 179
    const/16 v12, 0x1f3

    if-ge v10, v12, :cond_27

    if-lt v11, v12, :cond_1

    goto/16 :goto_20

    .line 180
    :cond_1
    const/16 v12, 0x14

    invoke-static {v4, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v12

    const/16 v14, 0x18

    invoke-static {v4, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v14

    const/16 v5, 0x1c

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v17

    .line 181
    const-wide/16 v19, 0x6674

    move/from16 v22, v9

    add-long v8, v12, v19

    const/16 v5, 0x40

    invoke-static {v0, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/16 v8, 0xa8

    add-long/2addr v14, v8

    const/16 v8, 0xc80

    invoke-static {v0, v14, v15, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 182
    nop

    .line 183
    const/4 v9, 0x2

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v23

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v24

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->signedHalf([BI)I

    move-result v26

    const/16 v6, 0xa

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->signedHalf([BI)I

    move-result v5

    move/from16 v6, v26

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    .line 184
    :goto_0
    nop

    .line 185
    const/16 v26, -0x1

    const/4 v9, 0x1

    if-eqz v10, :cond_4

    if-eq v10, v9, :cond_4

    const/4 v9, 0x2

    if-eq v10, v9, :cond_4

    const/16 v9, 0x15e

    if-ne v10, v9, :cond_3

    goto :goto_1

    :cond_3
    move/from16 v12, v24

    move/from16 v9, v26

    const/4 v13, 0x2

    goto :goto_6

    .line 186
    :cond_4
    :goto_1
    const-wide/32 v23, 0x8120

    add-long v12, v12, v23

    const/4 v9, 0x4

    invoke-static {v0, v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v12

    if-nez v12, :cond_5

    move/from16 v9, v26

    goto :goto_2

    :cond_5
    const/4 v9, 0x0

    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v12

    long-to-int v9, v12

    .line 187
    :goto_2
    if-ltz v9, :cond_6

    const/4 v12, 0x5

    if-ge v9, v12, :cond_6

    mul-int/lit8 v12, v9, 0x54

    int-to-long v12, v12

    const-wide/32 v23, 0x80f2560

    add-long v12, v12, v23

    const-wide/16 v23, 0x34

    add-long v12, v12, v23

    move/from16 v23, v9

    const/4 v9, 0x4

    invoke-static {v0, v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v12

    goto :goto_3

    :cond_6
    move/from16 v23, v9

    const/4 v12, 0x0

    .line 188
    :goto_3
    const/4 v9, 0x0

    if-nez v12, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v13

    div-int/lit8 v9, v13, 0x10

    :goto_4
    if-nez v12, :cond_8

    const/4 v12, 0x0

    const/4 v13, 0x2

    goto :goto_5

    :cond_8
    const/4 v13, 0x2

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v12

    div-int/lit8 v12, v12, 0x10

    :goto_5
    move/from16 v63, v23

    move/from16 v23, v9

    move/from16 v9, v63

    .line 190
    :goto_6
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move/from16 v16, v12

    const/4 v12, 0x6

    if-eq v7, v12, :cond_a

    const/16 v12, 0xa

    if-ne v7, v12, :cond_9

    move/from16 v12, v22

    move/from16 v22, v9

    const/4 v9, 0x6

    if-ne v12, v9, :cond_b

    goto :goto_7

    :cond_9
    move/from16 v12, v22

    move/from16 v22, v9

    goto :goto_8

    :cond_a
    move/from16 v12, v22

    move/from16 v22, v9

    :goto_7
    if-ne v10, v11, :cond_b

    const/4 v9, 0x1

    goto :goto_9

    :cond_b
    :goto_8
    const/4 v9, 0x0

    .line 191
    :goto_9
    move/from16 v26, v11

    if-eqz v9, :cond_20

    if-eqz v8, :cond_20

    .line 192
    const/4 v9, 0x0

    :goto_a
    const/16 v11, 0x20

    if-ge v9, v11, :cond_1f

    .line 193
    mul-int/lit8 v11, v9, 0x64

    move/from16 v53, v10

    add-int/lit8 v10, v11, 0x20

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v10

    move/from16 v54, v12

    add-int/lit8 v12, v11, 0x28

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v12

    move/from16 v55, v7

    add-int/lit8 v7, v11, 0x34

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v43

    .line 194
    add-int/lit8 v7, v11, 0x24

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v2

    add-int/lit8 v7, v11, 0x30

    move/from16 v56, v6

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v6

    move-object/from16 v57, v8

    move/from16 v58, v9

    int-to-long v8, v11

    add-long/2addr v8, v14

    cmp-long v8, v8, v17

    if-nez v8, :cond_c

    const/16 v39, 0x1

    goto :goto_b

    :cond_c
    const/16 v39, 0x0

    .line 195
    :goto_b
    const-wide/32 v8, 0x6010000

    cmp-long v8, v2, v8

    if-ltz v8, :cond_1e

    int-to-long v8, v12

    add-long/2addr v8, v2

    const-wide/32 v31, 0x6018000

    cmp-long v8, v8, v31

    if-gtz v8, :cond_1e

    if-eqz v12, :cond_1e

    const/16 v8, 0x8

    invoke-static {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->rom(JI)Z

    move-result v9

    if-nez v9, :cond_d

    move-object/from16 v61, v1

    move/from16 v29, v5

    move-object v2, v13

    move-wide/from16 v59, v14

    move-object/from16 v14, v57

    const/4 v5, 0x6

    const/16 v11, 0x8

    goto/16 :goto_19

    .line 196
    :cond_d
    invoke-static {v0, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v51

    const/16 v8, 0x400

    invoke-static {v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v9

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 197
    if-eqz v9, :cond_10

    const/4 v12, 0x0

    :goto_c
    move-wide/from16 v59, v14

    add-int/lit8 v14, v12, 0x8

    array-length v15, v9

    if-gt v14, v15, :cond_f

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v15

    move/from16 v31, v14

    const v14, 0x8000

    if-ne v15, v14, :cond_e

    move-object/from16 v61, v1

    move-object/from16 v62, v13

    goto :goto_d

    :cond_e
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->signedHalf([BI)I

    move-result v15

    move-object/from16 v61, v1

    add-int/lit8 v1, v12, 0x2

    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->signedHalf([BI)I

    move-result v1

    add-int/lit8 v12, v12, 0x4

    move-object/from16 v62, v13

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v12

    long-to-int v12, v12

    invoke-direct {v14, v15, v1, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;-><init>(III)V

    invoke-interface {v8, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v12, v31

    move-wide/from16 v14, v59

    move-object/from16 v1, v61

    move-object/from16 v13, v62

    goto :goto_c

    :cond_f
    move-object/from16 v61, v1

    move-object/from16 v62, v13

    goto :goto_d

    :cond_10
    move-object/from16 v61, v1

    move-object/from16 v62, v13

    move-wide/from16 v59, v14

    .line 198
    :goto_d
    and-int/lit8 v1, v10, 0x1

    if-eqz v1, :cond_12

    and-int/lit8 v1, v10, 0x8

    if-eqz v1, :cond_11

    const/4 v1, 0x6

    invoke-static {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v9

    const/16 v1, 0x8

    and-int/2addr v9, v1

    if-eqz v9, :cond_11

    goto :goto_e

    :cond_11
    const/16 v40, 0x0

    goto :goto_f

    :cond_12
    :goto_e
    const/16 v40, 0x1

    .line 199
    :goto_f
    add-int/lit8 v1, v11, 0x58

    aget-byte v1, v57, v1

    const/16 v9, 0xff

    and-int/2addr v1, v9

    .line 200
    if-nez v39, :cond_14

    const/4 v9, 0x0

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v12

    and-int/lit16 v9, v12, 0x800

    if-nez v9, :cond_13

    goto :goto_10

    :cond_13
    const/4 v9, 0x0

    goto :goto_11

    :cond_14
    :goto_10
    const/4 v9, -0x2

    .line 201
    :goto_11
    if-eqz v1, :cond_15

    const/4 v12, 0x4

    if-eq v1, v12, :cond_15

    const/16 v12, 0x80

    if-eq v1, v12, :cond_15

    const/16 v12, 0x84

    if-eq v1, v12, :cond_15

    add-int/lit8 v12, v11, 0x4c

    aget-byte v12, v57, v12

    const/16 v13, 0xff

    and-int/2addr v12, v13

    sub-int/2addr v9, v12

    move/from16 v41, v9

    goto :goto_12

    .line 202
    :cond_15
    move/from16 v41, v9

    :goto_12
    const/16 v9, 0x9

    if-eqz v39, :cond_16

    move-object/from16 v14, v57

    const/4 v12, 0x4

    :goto_13
    const/16 v13, 0xff

    const/4 v15, 0x4

    goto :goto_16

    :cond_16
    const/4 v12, 0x0

    invoke-static {v4, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v13

    and-int/lit16 v12, v13, 0x800

    if-eqz v12, :cond_19

    add-int/lit8 v12, v11, 0x4e

    aget-byte v13, v57, v12

    const/16 v14, 0xff

    and-int/2addr v13, v14

    const/16 v15, 0x6b

    if-eq v13, v15, :cond_18

    aget-byte v12, v57, v12

    and-int/2addr v12, v14

    const/16 v13, 0x6c

    if-ne v12, v13, :cond_17

    goto :goto_14

    :cond_17
    const/4 v12, 0x3

    goto :goto_15

    :cond_18
    :goto_14
    move v12, v9

    :goto_15
    move-object/from16 v14, v57

    goto :goto_13

    .line 203
    :cond_19
    and-int/lit16 v12, v10, 0x400

    if-eqz v12, :cond_1a

    add-int/lit8 v12, v11, 0x4d

    aget-byte v12, v57, v12

    const/16 v13, 0xff

    and-int/2addr v12, v13

    move-object/from16 v14, v57

    const/4 v15, 0x4

    goto :goto_16

    :cond_1a
    const/16 v13, 0xff

    add-int/lit8 v12, v11, 0x14

    move-object/from16 v14, v57

    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->signedHalf([BI)I

    move-result v12

    and-int/lit16 v15, v5, 0xff

    sub-int/2addr v12, v15

    and-int/2addr v12, v13

    const/4 v15, 0x4

    ushr-int/2addr v12, v15

    .line 204
    :goto_16
    and-int/2addr v12, v13

    invoke-static {v12, v9}, Ljava/lang/Math;->min(II)I

    move-result v45

    .line 205
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    add-int/lit8 v12, v11, 0x4e

    aget-byte v12, v14, v12

    and-int/2addr v12, v13

    add-int/lit8 v29, v11, 0x4b

    aget-byte v15, v14, v29

    and-int/2addr v15, v13

    add-int/lit8 v13, v11, 0x10

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->coordinate([BI)F

    move-result v37

    add-int/lit8 v13, v11, 0x14

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->coordinate([BI)F

    move-result v38

    ushr-int/lit8 v13, v43, 0x9

    and-int/lit8 v42, v13, 0x7

    add-int/lit8 v11, v11, 0x36

    aget-byte v13, v14, v11

    move/from16 v29, v5

    const/16 v5, 0xff

    and-int/2addr v13, v5

    .line 206
    aget-byte v5, v14, v11

    and-int/lit8 v5, v5, 0x10

    if-nez v5, :cond_1d

    aget-byte v5, v14, v11

    const/16 v11, 0x8

    and-int/2addr v5, v11

    if-eqz v5, :cond_1b

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v20

    and-int/lit8 v20, v20, 0x8

    if-nez v20, :cond_1b

    const/4 v5, 0x6

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v20

    const/16 v24, 0x1

    and-int/lit8 v20, v20, 0x1

    if-eqz v20, :cond_1c

    goto :goto_17

    :cond_1b
    const/4 v5, 0x6

    :cond_1c
    const/16 v46, 0xff

    goto :goto_18

    :cond_1d
    const/4 v5, 0x6

    const/16 v11, 0x8

    :goto_17
    const/16 v46, 0x2

    :goto_18
    invoke-static {v8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v52

    move-object/from16 v31, v9

    move/from16 v32, v58

    move/from16 v33, v12

    move/from16 v34, v15

    move/from16 v35, v1

    move/from16 v36, v10

    move/from16 v44, v13

    move-wide/from16 v47, v2

    move-wide/from16 v49, v6

    invoke-direct/range {v31 .. v52}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;-><init>(IIIIIFFZZIIIIIIJJ[BLjava/util/List;)V

    .line 205
    move-object/from16 v2, v62

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 195
    :cond_1e
    move-object/from16 v61, v1

    move/from16 v29, v5

    move-object v2, v13

    move-wide/from16 v59, v14

    move-object/from16 v14, v57

    const/4 v5, 0x6

    const/16 v11, 0x8

    .line 192
    :goto_19
    add-int/lit8 v9, v58, 0x1

    move-object v13, v2

    move-object v8, v14

    move/from16 v5, v29

    move/from16 v10, v53

    move/from16 v12, v54

    move/from16 v7, v55

    move/from16 v6, v56

    move-wide/from16 v14, v59

    move-object/from16 v1, v61

    move-wide/from16 v2, p1

    goto/16 :goto_a

    :cond_1f
    move-object/from16 v61, v1

    move/from16 v29, v5

    move/from16 v56, v6

    move/from16 v55, v7

    move/from16 v53, v10

    move/from16 v54, v12

    move-object v2, v13

    goto :goto_1a

    .line 191
    :cond_20
    move-object/from16 v61, v1

    move/from16 v29, v5

    move/from16 v56, v6

    move/from16 v55, v7

    move/from16 v53, v10

    move/from16 v54, v12

    move-object v2, v13

    .line 209
    :goto_1a
    const-wide/32 v5, 0x7000000

    const/16 v1, 0x400

    invoke-static {v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 210
    if-eqz v3, :cond_24

    const/4 v9, 0x0

    :goto_1b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_24

    .line 211
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    :cond_21
    :goto_1c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_22

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    iget-wide v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    cmp-long v10, v10, v12

    if-nez v10, :cond_21

    add-int/lit8 v8, v8, 0x1

    goto :goto_1c

    .line 212
    :cond_22
    const/4 v7, 0x1

    if-ne v8, v7, :cond_23

    move/from16 v11, v29

    move/from16 v10, v56

    invoke-static {v1, v3, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->displayed(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;[BII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    move-result-object v1

    invoke-interface {v2, v9, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :cond_23
    move/from16 v11, v29

    move/from16 v10, v56

    .line 210
    :goto_1d
    add-int/lit8 v9, v9, 0x1

    move/from16 v56, v10

    move/from16 v29, v11

    goto :goto_1b

    :cond_24
    move/from16 v11, v29

    move/from16 v10, v56

    .line 214
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x5

    new-array v13, v1, [I

    .line 215
    const/4 v7, 0x0

    :goto_1e
    if-ge v7, v1, :cond_26

    .line 216
    add-int/lit8 v8, v7, 0x2

    aget-byte v8, v61, v8

    const/16 v9, 0xff

    and-int/2addr v8, v9

    aput v8, v13, v7

    const/16 v9, 0xf

    if-lt v8, v9, :cond_25

    move-object/from16 v5, v61

    const/16 v6, 0x1c

    goto :goto_1f

    :cond_25
    mul-int/lit8 v9, v8, 0x48

    .line 217
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;

    add-int/lit8 v14, v9, 0x1e

    aget-byte v14, v61, v14

    const/16 v15, 0xff

    and-int/2addr v14, v15

    add-int/lit8 v17, v9, 0x1f

    aget-byte v1, v61, v17

    and-int/2addr v1, v15

    add-int/lit8 v15, v9, 0x14

    move-object/from16 v5, v61

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v32

    add-int/lit8 v6, v9, 0x16

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v33

    add-int/lit8 v6, v9, 0x18

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v34

    add-int/lit8 v6, v9, 0x1a

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v35

    const/16 v6, 0x1c

    add-int/2addr v9, v6

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v36

    move-object/from16 v27, v12

    move/from16 v28, v7

    move/from16 v29, v8

    move/from16 v30, v14

    move/from16 v31, v1

    invoke-direct/range {v27 .. v36}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$PartyMember;-><init>(IIIIIIIII)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    :goto_1f
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v61, v5

    const/4 v1, 0x5

    const-wide/32 v5, 0x7000000

    goto :goto_1e

    .line 219
    :cond_26
    new-instance v27, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    move-object/from16 v1, v27

    const/16 v5, 0x58

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v8

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    .line 220
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v15

    const-wide/16 v2, 0x8dc

    add-long v2, p1, v2

    const/16 v4, 0x12c

    invoke-static {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v17

    const-wide/16 v2, 0xe08

    add-long v2, p1, v2

    const/16 v4, 0xd4

    invoke-static {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v18

    .line 221
    const-wide/32 v2, 0x5000000

    const/16 v4, 0x400

    invoke-static {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v19

    const-wide/32 v2, 0x7000000

    invoke-static {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v20

    const-wide/32 v2, 0x4000000

    const/16 v4, 0x60

    invoke-static {v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v21

    move-wide/from16 v2, p1

    move/from16 v4, v55

    move/from16 v25, v11

    move/from16 v5, v54

    move v0, v10

    move/from16 v6, v53

    move/from16 v7, v26

    move/from16 v9, v22

    move/from16 v10, v23

    move/from16 v11, v16

    move v12, v0

    move-object v0, v13

    move/from16 v13, v25

    move-object/from16 v16, v0

    move-wide/from16 v22, p3

    invoke-direct/range {v1 .. v23}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;-><init>(JIIIIIIIIIILjava/util/List;Ljava/util/List;[I[B[B[B[B[BJ)V

    .line 219
    return-object v27

    .line 179
    :cond_27
    :goto_20
    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_28
    const/4 v0, 0x0

    :goto_21
    return-object v0
.end method

.method public static decodeCaptured([B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;
    .locals 4

    .line 249
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    array-length v1, p0

    const/high16 v2, 0x800000

    if-ne v1, v2, :cond_6

    if-eqz p1, :cond_6

    array-length v1, p1

    const/high16 v2, 0x40000

    if-ne v1, v2, :cond_6

    const/16 v1, 0xa0

    const/16 v2, 0xbe

    invoke-static {p0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->header([B)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-wide/32 v2, 0x8000000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/32 v2, 0x2000000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    if-eqz p2, :cond_1

    const-wide/32 v2, 0x6000000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz p3, :cond_2

    const-wide/32 v2, 0x5000000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v1, p0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    :cond_2
    if-eqz p4, :cond_3

    const-wide/32 p2, 0x7000000

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v1, p0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    if-eqz p5, :cond_4

    const-wide/32 p2, 0x4000000

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v1, p0, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    :cond_4
    const/16 p0, 0x400

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide p0

    const/16 p2, 0x7918

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result p2

    if-eqz p2, :cond_5

    const-wide/16 p2, 0x0

    invoke-static {v1, p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->decode(Ljava/util/Map;JJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    move-result-object v0

    :cond_5
    return-object v0

    .line 249
    :cond_6
    :goto_0
    return-object v0
.end method

.method private static displayed(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;[BII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;
    .locals 18

    .line 227
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z

    if-nez v2, :cond_c

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_7

    .line 228
    :cond_0
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunkLimit:I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 229
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v5, v2, :cond_a

    .line 230
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->packedAttributes:I

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flags:I

    add-int/2addr v10, v11

    .line 231
    and-int/lit16 v11, v10, 0x1ff

    ushr-int/lit8 v10, v10, 0x9

    and-int/lit8 v10, v10, 0x7

    .line 232
    iget-boolean v12, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flipX:Z

    iget-boolean v13, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    xor-int/2addr v12, v13

    .line 233
    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1
    const/16 v4, 0x80

    if-ge v14, v4, :cond_5

    .line 234
    mul-int/lit8 v4, v14, 0x8

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v3

    move/from16 v16, v2

    add-int/lit8 v2, v4, 0x2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v2

    move/from16 v17, v5

    add-int/lit8 v5, v4, 0x4

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v5

    .line 235
    and-int/lit16 v3, v3, 0x300

    if-nez v3, :cond_4

    and-int/lit16 v3, v5, 0x3ff

    if-ne v3, v11, :cond_4

    ushr-int/lit8 v3, v5, 0xc

    if-ne v3, v10, :cond_4

    and-int/lit16 v3, v2, 0x1000

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_2

    :cond_1
    const/4 v3, 0x0

    :goto_2
    if-ne v3, v12, :cond_4

    and-int/lit16 v2, v2, 0x2000

    if-eqz v2, :cond_2

    const/4 v3, 0x1

    goto :goto_3

    :cond_2
    const/4 v3, 0x0

    :goto_3
    iget-boolean v2, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flipY:Z

    if-eq v3, v2, :cond_3

    .line 236
    goto :goto_4

    .line 237
    :cond_3
    add-int/lit8 v15, v15, 0x1

    move v13, v4

    .line 233
    :cond_4
    :goto_4
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v16

    move/from16 v5, v17

    goto :goto_1

    .line 239
    :cond_5
    move/from16 v16, v2

    move/from16 v17, v5

    const/4 v2, 0x1

    if-eq v15, v2, :cond_6

    goto :goto_6

    .line 240
    :cond_6
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->horizontalFlip:Z

    if-eqz v2, :cond_7

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->x:I

    add-int/lit8 v2, v2, 0x8

    neg-int v2, v2

    goto :goto_5

    :cond_7
    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->x:I

    .line 241
    :goto_5
    add-int/lit8 v3, v13, 0x2

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x1ff

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldX:F

    float-to-int v4, v4

    sub-int v4, v4, p2

    add-int/2addr v4, v2

    const/16 v2, 0x200

    invoke-static {v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->wrappedDifference(III)I

    move-result v2

    .line 242
    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->worldY:F

    float-to-int v4, v4

    sub-int v4, v4, p3

    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->y:I

    add-int/2addr v4, v5

    const/16 v5, 0x100

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->wrappedDifference(III)I

    move-result v3

    .line 243
    if-eqz v7, :cond_9

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v2, :cond_8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v4, v3, :cond_9

    :cond_8
    return-object v0

    .line 244
    :cond_9
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    .line 229
    :goto_6
    add-int/lit8 v5, v17, 0x1

    move/from16 v2, v16

    goto/16 :goto_0

    .line 246
    :cond_a
    const/4 v1, 0x2

    if-lt v6, v1, :cond_b

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;IILcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$1;)V

    move-object v0, v1

    :cond_b
    return-object v0

    .line 227
    :cond_c
    :goto_7
    return-object v0
.end method

.method private finish(Ljava/util/Map;JJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JJ)",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    invoke-static {p1, p2, p3, p4, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->decode(Ljava/util/Map;JJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    move-result-object p4

    .line 158
    const/4 p5, 0x0

    const-wide/16 v0, 0x0

    if-nez p4, :cond_0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    const-string p1, "Entering area"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object p5

    .line 159
    :cond_0
    iget-object v2, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->hidden:Z

    if-nez v4, :cond_1

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    if-eqz v4, :cond_2

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->chunks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_2
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    const-string p1, "Connection interrupted"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object p5

    .line 160
    :cond_3
    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    .line 161
    const-wide/16 v0, 0x7614

    add-long/2addr v0, p2

    const/16 p5, 0xc0

    invoke-static {p1, v0, v1, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object p5

    .line 162
    const/16 v0, 0x14

    invoke-static {p5, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v0

    const/16 v2, 0x18

    invoke-static {p5, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v2

    const-wide/32 v4, 0x8120

    add-long/2addr v4, v0

    const/4 p5, 0x4

    invoke-static {p1, v4, v5, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object p1

    .line 163
    iget-boolean p5, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->field:Z

    if-nez p5, :cond_4

    iget-boolean p5, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->menu:Z

    if-eqz p5, :cond_6

    :cond_4
    iget-boolean p5, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->transitioning:Z

    if-nez p5, :cond_6

    const p5, 0x8124

    invoke-static {v0, v1, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result p5

    if-eqz p5, :cond_6

    const/16 p5, 0xd28

    invoke-static {v2, v3, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result p5

    if-eqz p5, :cond_6

    if-eqz p1, :cond_6

    .line 164
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedScene:J

    iput-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedManager:J

    iget p2, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->mapId:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedMap:I

    iget p2, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->targetMapId:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedTarget:I

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide p1

    long-to-int p1, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedWorld:I

    .line 165
    const-wide/32 p1, 0x6018000

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    const-wide/32 p1, 0x6010000

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramEnd:J

    .line 166
    iget-object p1, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    iget-wide v2, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    iget-object p3, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    if-eqz p3, :cond_5

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramEnd:J

    iget-wide v2, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->graphicsAddress:J

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Actor;->tiles:[B

    array-length p2, p2

    int-to-long p2, p2

    add-long/2addr v2, p2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramEnd:J

    goto :goto_0

    .line 168
    :cond_6
    iget-object p1, p4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;->statusString:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object p4
.end method

.method private static get(Ljava/util/Map;JI)[B
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 39
    new-array v0, p3, [B

    .line 40
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_3

    .line 41
    int-to-long v3, v2

    add-long/2addr v3, p1

    .line 42
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 43
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long v8, v3, v8

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 44
    if-eqz v6, :cond_0

    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-ltz v10, :cond_0

    array-length v10, v6

    int-to-long v10, v10

    cmp-long v10, v8, v10

    if-gez v10, :cond_0

    long-to-int v3, v8

    goto :goto_2

    .line 45
    :cond_0
    goto :goto_1

    .line 42
    :cond_1
    move v3, v1

    move-object v6, v7

    .line 46
    :goto_2
    if-nez v6, :cond_2

    return-object v7

    .line 47
    :cond_2
    sub-int v4, p3, v2

    array-length v5, v6

    sub-int/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v6, v3, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v4

    .line 48
    goto :goto_0

    .line 49
    :cond_3
    return-object v0
.end method

.method public static half([BI)I
    .locals 1

    .line 57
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

    .line 52
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    new-instance v1, Ljava/lang/String;

    const/16 v2, 0xa

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v0, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "FF4ADVANCE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x4

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v4, 0xc

    invoke-direct {v1, p0, v4, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 53
    const-string v2, "BZ4E"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x1c

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    if-nez p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 52
    :goto_0
    return v0
.end method

.method private static ram(JI)Z
    .locals 4

    .line 55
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

.method private readWarm(JZ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;
    .locals 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    move-object/from16 v6, p0

    iget-wide v2, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    iget-wide v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedScene:J

    iget-wide v4, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedManager:J

    .line 115
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 116
    const/16 v8, 0x44c

    invoke-direct {v6, v7, v2, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v8, 0x8dc

    add-long/2addr v8, v2

    const/16 v10, 0x12c

    invoke-direct {v6, v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v8, 0xe08

    add-long/2addr v8, v2

    const/16 v10, 0xd4

    invoke-direct {v6, v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 117
    const-wide/16 v8, 0x7614

    add-long/2addr v8, v2

    const/16 v10, 0xc0

    invoke-direct {v6, v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v11, 0x6674

    add-long/2addr v11, v0

    const/16 v13, 0x40

    invoke-direct {v6, v7, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v11, 0x8120

    add-long/2addr v11, v0

    const/4 v13, 0x4

    invoke-direct {v6, v7, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 118
    const-wide/16 v14, 0xa8

    add-long/2addr v14, v4

    const/16 v10, 0xc80

    invoke-direct {v6, v7, v14, v15, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 119
    move-wide/from16 v16, v11

    const-wide/32 v10, 0x5000000

    const/16 v12, 0x400

    invoke-direct {v6, v7, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0x7000000

    invoke-direct {v6, v7, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0x4000000

    const/16 v12, 0x60

    invoke-direct {v6, v7, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 120
    iget-wide v10, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramEnd:J

    move-wide/from16 v19, v14

    iget-wide v13, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    cmp-long v10, v10, v13

    if-lez v10, :cond_0

    iget-wide v10, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    iget-wide v13, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramEnd:J

    move-wide/from16 v21, v4

    iget-wide v4, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    sub-long/2addr v13, v4

    long-to-int v4, v13

    invoke-direct {v6, v7, v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    goto :goto_0

    :cond_0
    move-wide/from16 v21, v4

    .line 121
    :goto_0
    const-wide/32 v4, 0x8068fe8

    const/16 v10, 0x1e

    const-wide/32 v13, 0x80000a0

    const/16 v11, 0x8

    if-eqz p3, :cond_1

    invoke-direct {v6, v7, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    invoke-direct {v6, v7, v4, v5, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 122
    :cond_1
    const-wide/32 v4, 0x2000400

    const/4 v12, 0x4

    invoke-direct {v6, v7, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v23, 0x7668

    add-long v13, v2, v23

    invoke-direct {v6, v7, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v23, 0x761c

    add-long v10, v2, v23

    invoke-direct {v6, v7, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 123
    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v7

    invoke-static {v7, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v15

    const/16 v4, 0xc0

    invoke-static {v7, v8, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v5

    move-wide/from16 v25, v8

    move-wide/from16 v8, v16

    invoke-static {v7, v8, v9, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 124
    const-string v12, "Connection interrupted"

    move-wide/from16 v27, v8

    if-eqz v15, :cond_17

    if-eqz v5, :cond_17

    if-nez v4, :cond_2

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    goto/16 :goto_a

    .line 125
    :cond_2
    const/4 v9, 0x4

    invoke-static {v7, v13, v14, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v13

    invoke-static {v7, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v10

    .line 126
    const-string v11, "Entering area"

    if-eqz v13, :cond_16

    if-eqz v10, :cond_16

    const/4 v14, 0x0

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v9

    const/16 v8, 0x54

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v14

    if-ne v9, v14, :cond_16

    const/4 v9, 0x2

    invoke-static {v13, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v9

    const/16 v13, 0x56

    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v14

    if-ne v9, v14, :cond_16

    const/4 v9, 0x0

    invoke-static {v10, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v10

    const/16 v14, 0x8

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v13

    if-ne v10, v13, :cond_16

    .line 127
    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v13

    cmp-long v9, v13, v2

    if-nez v9, :cond_15

    const/16 v9, 0x14

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v9

    cmp-long v0, v9, v0

    if-nez v0, :cond_15

    const/16 v0, 0x18

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v0

    cmp-long v0, v0, v21

    if-nez v0, :cond_15

    .line 128
    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedMap:I

    if-ne v0, v1, :cond_14

    const/16 v0, 0x56

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v0

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedTarget:I

    if-ne v0, v1, :cond_14

    const/4 v0, 0x0

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v8

    long-to-int v0, v8

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedWorld:I

    if-eq v0, v1, :cond_3

    move-object v0, v11

    goto/16 :goto_9

    .line 131
    :cond_3
    if-eqz p3, :cond_6

    .line 132
    const/16 v0, 0x1e

    const-wide/32 v8, 0x80000a0

    invoke-static {v7, v8, v9, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v0

    const/16 v1, 0x8

    const-wide/32 v8, 0x8068fe8

    invoke-static {v7, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v5

    .line 133
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->header([B)Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz v5, :cond_5

    new-array v0, v1, [B

    fill-array-data v0, :array_0

    invoke-static {v5, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 136
    :cond_4
    const/4 v0, 0x1

    iput-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verified:Z

    move-wide/from16 v8, p1

    iput-wide v8, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verifiedAt:J

    const/4 v0, 0x0

    goto :goto_2

    .line 134
    :cond_5
    :goto_1
    const-wide/16 v0, 0x0

    iput-wide v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    const/4 v0, 0x0

    iput-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verified:Z

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-string v0, "Different game"

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0

    .line 131
    :cond_6
    move-wide/from16 v8, p1

    const/4 v0, 0x0

    .line 138
    :goto_2
    move-wide/from16 v13, v19

    const/16 v1, 0xc80

    invoke-static {v7, v13, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 139
    if-nez v1, :cond_7

    const-wide/16 v1, 0x0

    iput-wide v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    iput-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object v0

    .line 140
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 141
    const/4 v5, 0x0

    const-wide/32 v29, 0x6010000

    const-wide/32 v31, 0x6018000

    :goto_3
    const/16 v10, 0x20

    if-ge v5, v10, :cond_b

    .line 142
    mul-int/lit8 v10, v5, 0x64

    add-int/lit8 v14, v10, 0x24

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v14

    add-int/lit8 v12, v10, 0x30

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v12

    add-int/lit8 v10, v10, 0x28

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v10

    .line 143
    const-wide/32 v21, 0x6010000

    cmp-long v18, v14, v21

    if-ltz v18, :cond_9

    int-to-long v8, v10

    add-long/2addr v8, v14

    const-wide/32 v19, 0x6018000

    cmp-long v18, v8, v19

    if-gtz v18, :cond_8

    if-lez v10, :cond_8

    move-object/from16 v18, v11

    move-wide/from16 v10, v31

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v31

    move-wide/from16 v14, v29

    invoke-static {v14, v15, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v29

    goto :goto_5

    :cond_8
    move-object/from16 v18, v11

    move-wide/from16 v14, v29

    move-wide/from16 v10, v31

    goto :goto_4

    :cond_9
    move-object/from16 v18, v11

    move-wide/from16 v14, v29

    move-wide/from16 v10, v31

    const-wide/32 v19, 0x6018000

    .line 144
    :goto_4
    move-wide/from16 v31, v10

    move-wide/from16 v29, v14

    :goto_5
    const/16 v8, 0x400

    invoke-static {v12, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->rom(JI)Z

    move-result v9

    if-eqz v9, :cond_a

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    invoke-direct {v6, v0, v12, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x0

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    :cond_a
    add-int/lit8 v5, v5, 0x1

    move-wide/from16 v8, p1

    move-object/from16 v11, v18

    goto :goto_3

    .line 146
    :cond_b
    move-object/from16 v18, v11

    move-wide/from16 v14, v29

    move-wide/from16 v10, v31

    cmp-long v1, v14, v10

    if-lez v1, :cond_d

    iget-wide v8, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramStart:J

    cmp-long v1, v10, v8

    if-ltz v1, :cond_c

    iget-wide v8, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedVramEnd:J

    cmp-long v1, v14, v8

    if-lez v1, :cond_d

    :cond_c
    sub-long v8, v14, v10

    long-to-int v1, v8

    invoke-direct {v6, v0, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 147
    :cond_d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    .line 148
    move-wide/from16 v8, v25

    const/16 v1, 0xc0

    invoke-direct {v6, v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    move-wide/from16 v8, v27

    const/4 v1, 0x4

    invoke-direct {v6, v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0x2000400

    invoke-direct {v6, v0, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 149
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, v8, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 150
    invoke-static {v7, v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->stable(Ljava/util/Map;Ljava/util/Map;J)Z

    move-result v5

    if-eqz v5, :cond_12

    if-eqz v1, :cond_12

    const/4 v5, 0x0

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v8

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v4

    cmp-long v1, v8, v4

    if-eqz v1, :cond_e

    goto :goto_7

    .line 151
    :cond_e
    new-instance v1, Ljava/util/ArrayList;

    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_10

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const/16 v5, 0x400

    invoke-static {v0, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v8

    if-eqz v8, :cond_f

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v9, v4, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_f
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v8, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_10
    const/16 v5, 0x400

    goto :goto_6

    .line 152
    :cond_11
    invoke-interface {v7, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_8

    .line 150
    :cond_12
    :goto_7
    const-wide/16 v0, 0x0

    iput-wide v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    move-object/from16 v0, v18

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0

    .line 154
    :cond_13
    :goto_8
    move-object/from16 v0, p0

    move-object v1, v7

    move-wide/from16 v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->finish(Ljava/util/Map;JJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    move-result-object v0

    return-object v0

    .line 128
    :cond_14
    move-object v0, v11

    goto :goto_9

    .line 127
    :cond_15
    move-object v0, v11

    goto :goto_9

    .line 126
    :cond_16
    move-object v0, v11

    .line 129
    :goto_9
    const-wide/16 v1, 0x0

    iput-wide v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0

    .line 124
    :cond_17
    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    :goto_a
    iput-wide v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    iput-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object v0

    nop

    :array_0
    .array-data 1
        0x1t
        0x48t
        0x0t
        0x68t
        0x70t
        0x47t
        0x0t
        0x0t
    .end array-data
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

    .line 33
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->pair:Ljava/lang/reflect/Constructor;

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

    .line 34
    :cond_0
    return-void
.end method

.method private static rom(JI)Z
    .locals 4

    .line 56
    const-wide/16 v0, 0x1

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    add-long/2addr p0, v0

    const-wide/32 v0, 0x8800000

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static signedHalf([BI)I
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private static stable(Ljava/util/Map;Ljava/util/Map;J)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;J)Z"
        }
    .end annotation

    .line 171
    const-wide/32 v0, 0x2000400

    const/4 v2, 0x4

    invoke-static {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v0

    const-wide/16 v1, 0x7614

    add-long/2addr v1, p2

    const/16 v3, 0xc0

    invoke-static {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object p0

    invoke-static {p1, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object p1

    .line 172
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v2

    cmp-long p2, v2, p2

    if-nez p2, :cond_0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    const/16 p2, 0x8

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p3

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p2

    if-ne p3, p2, :cond_0

    .line 173
    const/16 p2, 0x54

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p3

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p2

    if-ne p3, p2, :cond_0

    const/16 p2, 0x56

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p3

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result p2

    if-ne p3, p2, :cond_0

    const/16 p2, 0x18

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v2

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-nez p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 172
    :goto_0
    return v1
.end method

.method public static word([BI)J
    .locals 7

    .line 59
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

.method private static wrappedDifference(III)I
    .locals 0

    .line 224
    sub-int/2addr p0, p1

    add-int/lit8 p1, p2, -0x1

    and-int/2addr p0, p1

    div-int/lit8 p1, p2, 0x2

    if-lt p0, p1, :cond_0

    sub-int/2addr p0, p2

    :cond_0
    return p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;
    .locals 35

    .line 64
    move-object/from16 v7, p0

    const-string v8, "Connection interrupted"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verified:Z

    if-eqz v0, :cond_1

    iget-wide v3, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verifiedAt:J

    sub-long v3, v5, v3

    const-wide/32 v12, 0x3b9aca00

    cmp-long v0, v3, v12

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 65
    :goto_1
    iget-wide v3, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    cmp-long v3, v3, v9

    if-eqz v3, :cond_2

    invoke-direct {v7, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->readWarm(JZ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    move-result-object v0

    return-object v0

    .line 66
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-wide/32 v12, 0x2000400

    const/4 v4, 0x4

    invoke-direct {v7, v3, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 67
    const-wide/32 v14, 0x8068fe8

    const/16 v9, 0x1e

    const-wide/32 v1, 0x80000a0

    const/16 v10, 0x8

    if-eqz v0, :cond_3

    invoke-direct {v7, v3, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    invoke-direct {v7, v3, v14, v15, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 68
    :cond_3
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    const-wide/32 v14, 0x80f2560

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x1a4

    if-nez v1, :cond_4

    invoke-direct {v7, v3, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 69
    :cond_4
    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v3, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v2, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-static {v3, v12, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 70
    if-nez v1, :cond_6

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object v11

    .line 71
    :cond_6
    if-eqz v0, :cond_9

    .line 72
    const-wide/32 v14, 0x80000a0

    invoke-static {v3, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v0

    const/16 v2, 0x8

    const-wide/32 v9, 0x8068fe8

    invoke-static {v3, v9, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v9

    .line 73
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->header([B)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz v9, :cond_8

    const/16 v0, 0x8

    new-array v2, v0, [B

    fill-array-data v2, :array_0

    invoke-static {v9, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2

    .line 76
    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verified:Z

    iput-wide v5, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verifiedAt:J

    goto :goto_3

    .line 74
    :cond_8
    :goto_2
    const/4 v0, 0x0

    iput-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->verified:Z

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const-string v0, "Different game"

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object v11

    .line 78
    :cond_9
    :goto_3
    const/4 v0, 0x0

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v9

    const/16 v1, 0x7918

    invoke-static {v9, v10, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v0, "Waiting for gameplay"

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object v11

    .line 79
    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/16 v2, 0x44c

    invoke-direct {v7, v1, v9, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v14, 0x8dc

    add-long/2addr v14, v9

    const/16 v2, 0x12c

    invoke-direct {v7, v1, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 80
    const-wide/16 v14, 0xe08

    add-long/2addr v14, v9

    const/16 v2, 0xd4

    invoke-direct {v7, v1, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/16 v14, 0x7614

    add-long/2addr v14, v9

    const/16 v2, 0xc0

    invoke-direct {v7, v1, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 81
    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 82
    invoke-static {v3, v14, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v1

    if-nez v1, :cond_b

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    return-object v11

    .line 83
    :cond_b
    const/16 v0, 0x14

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v11

    const/16 v0, 0x18

    move-object v13, v3

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v2

    const/16 v0, 0x8

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v0

    .line 84
    const/4 v1, 0x6

    if-eq v0, v1, :cond_d

    const/16 v1, 0xa

    if-ne v0, v1, :cond_c

    goto :goto_4

    :cond_c
    move-wide/from16 v23, v5

    move-object/from16 v16, v8

    move-wide v3, v9

    move-object v10, v13

    goto/16 :goto_b

    .line 85
    :cond_d
    :goto_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 86
    const v1, 0x8124

    invoke-static {v11, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result v17

    const-wide/32 v18, 0x8120

    if-eqz v17, :cond_e

    const-wide/16 v20, 0x6674

    move-wide/from16 v22, v2

    add-long v1, v11, v20

    const/16 v3, 0x40

    invoke-direct {v7, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    add-long v1, v11, v18

    invoke-direct {v7, v0, v1, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    goto :goto_5

    :cond_e
    move-wide/from16 v22, v2

    .line 87
    :goto_5
    const/16 v1, 0xd28

    move-wide/from16 v2, v22

    invoke-static {v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result v1

    const/16 v4, 0xc80

    const-wide/16 v21, 0xa8

    if-eqz v1, :cond_f

    move-wide/from16 v23, v5

    add-long v5, v2, v21

    invoke-direct {v7, v0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    goto :goto_6

    :cond_f
    move-wide/from16 v23, v5

    .line 88
    :goto_6
    const-wide/32 v5, 0x5000000

    const/16 v1, 0x400

    invoke-direct {v7, v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v5, 0x7000000

    invoke-direct {v7, v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v5, 0x4000000

    const/16 v1, 0x60

    invoke-direct {v7, v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 89
    const/16 v1, 0xc0

    invoke-direct {v7, v0, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const/4 v1, 0x4

    const-wide/32 v5, 0x2000400

    invoke-direct {v7, v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 90
    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 91
    invoke-static {v13, v0, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->stable(Ljava/util/Map;Ljava/util/Map;J)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v5, "Entering area"

    if-nez v1, :cond_10

    :try_start_1
    iput-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 92
    :cond_10
    invoke-interface {v13, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 93
    add-long v2, v2, v21

    invoke-static {v13, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 94
    if-eqz v0, :cond_1b

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    const-wide/32 v21, 0x6018000

    move-wide/from16 v27, v21

    const/4 v4, 0x0

    const-wide/32 v25, 0x6010000

    :goto_7
    const/16 v6, 0x20

    if-ge v4, v6, :cond_14

    .line 97
    mul-int/lit8 v6, v4, 0x64

    add-int/lit8 v2, v6, 0x24

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v16, v8

    add-int/lit8 v8, v6, 0x30

    move-wide/from16 v31, v9

    :try_start_2
    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->word([BI)J

    move-result-wide v8

    add-int/lit8 v6, v6, 0x28

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->half([BI)I

    move-result v6

    .line 98
    const-wide/32 v29, 0x6010000

    cmp-long v10, v2, v29

    if-ltz v10, :cond_12

    move-object v10, v13

    move-wide/from16 v33, v14

    int-to-long v13, v6

    add-long/2addr v13, v2

    cmp-long v15, v13, v21

    if-gtz v15, :cond_11

    if-lez v6, :cond_11

    move-object v15, v5

    move-wide/from16 v5, v27

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v27

    move-wide/from16 v2, v25

    invoke-static {v2, v3, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v25

    goto :goto_9

    :cond_11
    move-object v15, v5

    move-wide/from16 v2, v25

    goto :goto_8

    :cond_12
    move-object v10, v13

    move-wide/from16 v33, v14

    move-wide/from16 v2, v25

    move-object v15, v5

    :goto_8
    move-wide/from16 v5, v27

    .line 99
    move-wide/from16 v25, v2

    move-wide/from16 v27, v5

    :goto_9
    const/16 v2, 0x400

    invoke-static {v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->rom(JI)Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    const/16 v2, 0x400

    invoke-direct {v7, v1, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    :cond_13
    add-int/lit8 v4, v4, 0x1

    move-object v13, v10

    move-object v5, v15

    move-object/from16 v8, v16

    move-wide/from16 v9, v31

    move-wide/from16 v14, v33

    goto :goto_7

    .line 101
    :cond_14
    move-object/from16 v16, v8

    move-wide/from16 v31, v9

    move-object v10, v13

    move-wide/from16 v33, v14

    move-wide/from16 v2, v25

    move-object v15, v5

    move-wide/from16 v5, v27

    cmp-long v0, v2, v5

    if-lez v0, :cond_15

    sub-long/2addr v2, v5

    long-to-int v0, v2

    invoke-direct {v7, v1, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 102
    :cond_15
    const v0, 0x8124

    invoke-static {v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->ram(JI)Z

    move-result v0

    if-eqz v0, :cond_16

    add-long v11, v11, v18

    const/4 v0, 0x4

    invoke-direct {v7, v1, v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 103
    :cond_16
    move-wide/from16 v2, v33

    const/16 v0, 0xc0

    invoke-direct {v7, v1, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    const/4 v0, 0x4

    const-wide/32 v2, 0x2000400

    invoke-direct {v7, v1, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->request(Ljava/util/List;JI)V

    .line 104
    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 105
    move-wide/from16 v3, v31

    invoke-static {v10, v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->stable(Ljava/util/Map;Ljava/util/Map;J)Z

    move-result v1

    if-nez v1, :cond_17

    move-object v0, v15

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 106
    :cond_17
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_19

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/16 v8, 0x400

    invoke-static {v0, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->get(Ljava/util/Map;JI)[B

    move-result-object v5

    if-eqz v5, :cond_18

    iget-object v6, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v6, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_18
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->romCache:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_19
    const/16 v8, 0x400

    goto :goto_a

    .line 107
    :cond_1a
    invoke-interface {v10, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_b

    .line 94
    :cond_1b
    move-object/from16 v16, v8

    move-wide v3, v9

    move-object v10, v13

    .line 110
    :goto_b
    move-object/from16 v1, p0

    move-object v2, v10

    move-wide/from16 v5, v23

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->finish(Ljava/util/Map;JJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Snapshot;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    .line 111
    :catch_0
    move-exception v0

    goto :goto_c

    :catch_1
    move-exception v0

    move-object/from16 v16, v8

    :goto_c
    const-wide/16 v1, 0x0

    iput-wide v1, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->cachedGame:J

    move-object/from16 v1, v16

    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    :array_0
    .array-data 1
        0x1t
        0x48t
        0x0t
        0x68t
        0x70t
        0x47t
        0x0t
        0x0t
    .end array-data
.end method
