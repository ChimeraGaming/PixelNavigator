.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;
.super Ljava/lang/Object;
.source "FinalFantasyVState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;
    }
.end annotation


# static fields
.field private static final ENGINE:[B

.field private static final IAN:[B

.field public static final NPC_COUNT:I = 0x1c

.field public static final NPC_OFFSET:I = 0x1368

.field public static final NPC_SIZE:I = 0x14

.field public static final ROOT_POINTER:J = 0x2000fd4L

.field public static final ROOT_SIZE:I = 0x43cc

.field public static final SAVE_SIZE:I = 0x1e0c

.field private static final SHAPES:[[[I

.field private static final TREASURES:[B


# instance fields
.field private cachedLocal:Z

.field private cachedRenderer:J

.field private cachedRoot:J

.field private cachedSave:J

.field private cachedScene:J

.field private cachedVramSize:I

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

.field public volatile status:Ljava/lang/String;

.field private verified:Z

.field private verifiedAt:J


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 16
    const/16 v0, 0x10

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    .line 17
    const/16 v1, 0xa

    new-array v1, v1, [B

    fill-array-data v1, :array_1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    .line 18
    const/4 v1, 0x4

    new-array v1, v1, [B

    fill-array-data v1, :array_2

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->TREASURES:[B

    .line 142
    const/16 v1, 0x8

    filled-new-array {v1, v1}, [I

    move-result-object v2

    filled-new-array {v0, v0}, [I

    move-result-object v3

    const/16 v4, 0x20

    filled-new-array {v4, v4}, [I

    move-result-object v5

    const/16 v6, 0x40

    filled-new-array {v6, v6}, [I

    move-result-object v7

    filled-new-array {v2, v3, v5, v7}, [[I

    move-result-object v2

    filled-new-array {v0, v1}, [I

    move-result-object v3

    filled-new-array {v4, v1}, [I

    move-result-object v5

    filled-new-array {v4, v0}, [I

    move-result-object v7

    filled-new-array {v6, v4}, [I

    move-result-object v8

    filled-new-array {v3, v5, v7, v8}, [[I

    move-result-object v3

    filled-new-array {v1, v0}, [I

    move-result-object v5

    filled-new-array {v1, v4}, [I

    move-result-object v1

    filled-new-array {v0, v4}, [I

    move-result-object v0

    filled-new-array {v4, v6}, [I

    move-result-object v4

    filled-new-array {v5, v1, v0, v4}, [[I

    move-result-object v0

    filled-new-array {v2, v3, v0}, [[[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->SHAPES:[[[I

    return-void

    nop

    :array_0
    .array-data 1
        -0x10t
        -0x4bt
        0x47t
        0x46t
        -0x80t
        -0x4ct
        0x15t
        0x4ft
        0x3et
        0x68t
        0x0t
        0x2et
        0x21t
        -0x2ft
        0x14t
        0x48t
    .end array-data

    :array_1
    .array-data 1
        0x1dt
        -0x10t
        0x19t
        -0x2t
        0x2t
        0x1ct
        0x6t
        0x2at
        0x1t
        -0x30t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x64t
        0x0t
        0x66t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, "Waiting for Final Fantasy V"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->pair:Ljava/lang/reflect/Constructor;

    .line 29
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->read:Ljava/lang/reflect/Method;

    .line 30
    return-void
.end method

.method static synthetic access$100(JI)Z
    .locals 0

    .line 13
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result p0

    return p0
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

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->client:Ljava/lang/Object;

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

.method private static decode(JJ[B[B[B[B[B[B[B[B[BJ[B[B[B[BIJ[B[B[BJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;
    .locals 39

    .line 158
    move-object/from16 v15, p4

    move-object/from16 v14, p5

    move-object/from16 v13, p7

    move-object/from16 v0, p8

    move-object/from16 v12, p10

    move-object/from16 v11, p11

    const/4 v1, 0x0

    aget-byte v2, v15, v1

    and-int/lit16 v5, v2, 0xff

    const/4 v2, 0x1

    aget-byte v3, v15, v2

    and-int/lit16 v6, v3, 0xff

    const/16 v3, 0x7f2

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v7

    const/16 v3, 0x7f4

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v8

    .line 159
    const/4 v3, 0x4

    if-gt v7, v3, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v1

    :goto_0
    const/4 v9, 0x5

    const/16 v10, 0x223

    if-ne v5, v9, :cond_1

    if-ne v7, v8, :cond_1

    if-ge v7, v10, :cond_1

    move/from16 v16, v2

    goto :goto_1

    :cond_1
    move/from16 v16, v1

    .line 160
    :goto_1
    const/4 v2, 0x0

    if-ne v5, v9, :cond_3

    if-ge v7, v10, :cond_2

    if-lt v8, v10, :cond_3

    :cond_2
    return-object v2

    .line 161
    :cond_3
    const/16 v9, 0x14

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v9

    const/16 v10, 0x16

    invoke-static {v15, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v18

    .line 162
    const/16 v19, 0x7f9

    aget-byte v2, v14, v19

    and-int/lit16 v2, v2, 0xff

    .line 163
    const/16 v10, 0x886

    const/16 v1, 0x884

    if-eqz v4, :cond_6

    .line 164
    invoke-static {v14, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v1

    invoke-static {v14, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v10

    .line 165
    const/16 v19, 0x7f6

    aget-byte v3, v14, v19

    and-int/lit16 v3, v3, 0xff

    mul-int/lit8 v3, v3, 0x10

    add-int/lit8 v3, v3, 0x8

    int-to-float v3, v3

    move/from16 v26, v8

    const/4 v8, 0x3

    if-ne v2, v8, :cond_4

    const/4 v8, 0x1

    goto :goto_2

    :cond_4
    const/4 v8, 0x0

    :goto_2
    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->fraction(IZ)F

    move-result v8

    add-float/2addr v3, v8

    const/16 v8, 0x7f7

    aget-byte v8, v14, v8

    and-int/lit16 v8, v8, 0xff

    mul-int/lit8 v8, v8, 0x10

    add-int/lit8 v8, v8, 0x8

    int-to-float v8, v8

    move/from16 v27, v7

    if-nez v2, :cond_5

    const/4 v7, 0x1

    goto :goto_3

    :cond_5
    const/4 v7, 0x0

    :goto_3
    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->fraction(IZ)F

    move-result v7

    add-float/2addr v8, v7

    .line 166
    const/16 v7, 0x28

    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->reference([BI)I

    move-result v7

    ushr-int/lit8 v7, v7, 0x8

    const/16 v19, 0x2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v9

    const/16 v9, 0x200

    invoke-static {v7, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->wrappedDifference(III)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v3, v1

    .line 167
    const/16 v1, 0x2c

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->reference([BI)I

    move-result v1

    ushr-int/lit8 v1, v1, 0x8

    div-int/lit8 v10, v10, 0x2

    add-int v10, v10, v18

    invoke-static {v1, v10, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->wrappedDifference(III)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v8, v1

    .line 168
    float-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v1, v9

    add-int/lit8 v1, v1, -0x70

    float-to-double v9, v8

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v7, v9

    add-int/lit8 v7, v7, -0x50

    .line 169
    move v9, v1

    move v10, v7

    goto/16 :goto_6

    .line 170
    :cond_6
    move/from16 v27, v7

    move/from16 v26, v8

    invoke-static {v14, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v1

    const/4 v3, 0x2

    div-int/2addr v1, v3

    add-int/lit8 v1, v1, 0x18

    const/16 v7, 0x22

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signedHalf([BI)I

    move-result v8

    add-int/2addr v1, v8

    invoke-static {v14, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v8

    div-int/2addr v8, v3

    add-int/lit8 v8, v8, 0x8

    const/16 v3, 0x24

    invoke-static {v13, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signedHalf([BI)I

    move-result v9

    add-int/2addr v8, v9

    .line 171
    if-eqz p17, :cond_8

    const/4 v9, 0x0

    :goto_4
    const/4 v10, 0x4

    if-ge v9, v10, :cond_8

    aget-byte v3, p17, v9

    and-int/lit16 v3, v3, 0xff

    if-nez v3, :cond_7

    const/4 v3, 0x0

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v22

    const/16 v3, 0x100

    shl-int v28, v3, v9

    and-int v3, v22, v28

    if-eqz v3, :cond_7

    mul-int/2addr v9, v10

    add-int/lit8 v1, v9, 0x14

    invoke-static {v15, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v1

    const/16 v3, 0x16

    add-int/2addr v9, v3

    invoke-static {v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v8

    goto :goto_5

    :cond_7
    const/16 v3, 0x16

    add-int/lit8 v9, v9, 0x1

    const/16 v3, 0x24

    goto :goto_4

    .line 172
    :cond_8
    :goto_5
    const/16 v3, 0x8db

    aget-byte v3, v14, v3

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v3, v1

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signedHalf([BI)I

    move-result v7

    sub-int/2addr v3, v7

    int-to-float v3, v3

    .line 173
    const/16 v7, 0x8dc

    aget-byte v7, v14, v7

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v7, v8

    const/16 v9, 0x24

    invoke-static {v13, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signedHalf([BI)I

    move-result v9

    sub-int/2addr v7, v9

    add-int/lit8 v7, v7, -0x20

    int-to-float v7, v7

    move v9, v1

    move v10, v8

    move v8, v7

    .line 175
    :goto_6
    const/16 v1, 0x8d3

    aget-byte v1, v14, v1

    and-int/lit16 v1, v1, 0xff

    if-eqz v1, :cond_9

    const/16 v1, 0x8e2

    aget-byte v1, v14, v1

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_9

    const/4 v1, 0x1

    goto :goto_7

    :cond_9
    const/4 v1, 0x0

    .line 176
    :goto_7
    if-eqz v16, :cond_a

    if-eqz v1, :cond_a

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    const/4 v7, 0x0

    invoke-direct {v1, v3, v8, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;-><init>(FFILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$1;)V

    move-object/from16 v18, v1

    goto :goto_8

    :cond_a
    const/4 v7, 0x0

    move-object/from16 v18, v7

    :goto_8
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 177
    if-eqz v16, :cond_15

    const/4 v3, 0x0

    :goto_9
    const/16 v1, 0x80

    if-ge v3, v1, :cond_15

    .line 178
    mul-int/lit8 v1, v3, 0x8

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v2

    add-int/lit8 v7, v1, 0x2

    invoke-static {v12, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v7

    const/16 v19, 0x4

    add-int/lit8 v1, v1, 0x4

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v32

    ushr-int/lit8 v1, v2, 0xe

    ushr-int/lit8 v20, v7, 0xe

    .line 179
    const/4 v11, 0x3

    if-eq v1, v11, :cond_13

    and-int/lit16 v11, v2, 0x100

    if-nez v11, :cond_c

    and-int/lit16 v11, v2, 0x200

    if-nez v11, :cond_b

    goto :goto_a

    :cond_b
    const/16 v22, 0x3

    goto/16 :goto_d

    :cond_c
    :goto_a
    ushr-int/lit8 v11, v2, 0xa

    const/16 v22, 0x3

    and-int/lit8 v11, v11, 0x3

    const/4 v12, 0x2

    if-ne v11, v12, :cond_d

    goto :goto_d

    .line 180
    :cond_d
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->SHAPES:[[[I

    aget-object v11, v11, v1

    aget-object v11, v11, v20

    const/16 v21, 0x0

    aget v35, v11, v21

    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->SHAPES:[[[I

    aget-object v1, v11, v1

    aget-object v1, v1, v20

    const/4 v11, 0x1

    aget v36, v1, v11

    and-int/lit16 v1, v7, 0x1ff

    and-int/lit16 v11, v2, 0xff

    .line 181
    const/16 v12, 0x100

    if-lt v1, v12, :cond_e

    add-int/lit16 v1, v1, -0x200

    :cond_e
    const/16 v12, 0xa0

    if-lt v11, v12, :cond_f

    add-int/lit16 v11, v11, -0x100

    .line 182
    :cond_f
    and-int/lit16 v12, v2, 0x300

    const/16 v13, 0x300

    if-ne v12, v13, :cond_10

    mul-int/lit8 v20, v35, 0x2

    goto :goto_b

    :cond_10
    move/from16 v20, v35

    :goto_b
    if-ne v12, v13, :cond_11

    mul-int/lit8 v12, v36, 0x2

    goto :goto_c

    :cond_11
    move/from16 v12, v36

    .line 183
    :goto_c
    const/16 v13, 0xf0

    if-ge v1, v13, :cond_14

    const/16 v13, 0xa0

    if-ge v11, v13, :cond_14

    add-int v20, v1, v20

    if-lez v20, :cond_14

    add-int/2addr v12, v11

    if-gtz v12, :cond_12

    goto :goto_d

    .line 184
    :cond_12
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    move-object/from16 v28, v12

    move/from16 v29, v3

    move/from16 v30, v2

    move/from16 v31, v7

    move/from16 v33, v1

    move/from16 v34, v11

    move/from16 v37, v9

    move/from16 v38, v10

    invoke-direct/range {v28 .. v38}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;-><init>(IIIIIIIIII)V

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 179
    :cond_13
    move/from16 v22, v11

    .line 177
    :cond_14
    :goto_d
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v13, p7

    move-object/from16 v12, p10

    move-object/from16 v11, p11

    goto/16 :goto_9

    .line 186
    :cond_15
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x8f1

    aget-byte v1, v14, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x1c

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 187
    if-eqz v16, :cond_16

    if-nez v4, :cond_16

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v1, :cond_16

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;

    mul-int/lit8 v4, v3, 0x14

    add-int/lit8 v4, v4, 0xc

    add-int/lit8 v7, v3, 0x1

    mul-int/lit8 v11, v7, 0x14

    add-int/lit8 v11, v11, 0xc

    move-object/from16 v12, p6

    invoke-static {v12, v4, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;-><init>(I[B)V

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v7

    goto :goto_e

    :cond_16
    move-object/from16 v12, p6

    .line 188
    const v1, 0x8000

    new-array v2, v1, [B

    move-object/from16 v20, v2

    array-length v3, v0

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 189
    new-instance v37, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    move-object/from16 v0, v37

    move-wide/from16 v1, p0

    move-wide/from16 v3, p2

    move/from16 v7, v27

    move-object/from16 v16, v8

    move/from16 v8, v26

    move-object/from16 v11, v18

    move-object/from16 v12, v16

    move-object/from16 v14, p5

    move-object/from16 v15, p6

    move-object/from16 v16, p7

    move-object/from16 v17, p9

    move-object/from16 v18, p10

    move-object/from16 v19, p11

    move-object/from16 v21, p12

    move-wide/from16 v22, p13

    move-object/from16 v24, p15

    move-object/from16 v25, p16

    move-object/from16 v26, p17

    move-object/from16 v27, p4

    move-object/from16 v28, p18

    move/from16 v29, p19

    move-wide/from16 v30, p20

    move-object/from16 v32, p22

    move-object/from16 v33, p23

    move-object/from16 v34, p24

    move-wide/from16 v35, p25

    invoke-direct/range {v0 .. v36}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;-><init>(JJIIIIIILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;Ljava/util/List;Ljava/util/List;[B[B[B[B[B[B[B[BJ[B[B[B[B[BIJ[B[B[BJ)V

    return-object v37
.end method

.method public static decodeCaptured([B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;
    .locals 34

    .line 196
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v3, p5

    const/4 v4, 0x0

    if-eqz v0, :cond_e

    array-length v5, v0

    const/high16 v6, 0x800000

    if-ne v5, v6, :cond_e

    if-eqz v1, :cond_e

    array-length v5, v1

    const/high16 v6, 0x40000

    if-ne v5, v6, :cond_e

    const/16 v5, 0xa0

    const/16 v6, 0xbe

    invoke-static {v0, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->header([B)Z

    move-result v5

    if-eqz v5, :cond_e

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    array-length v6, v6

    const v7, 0x908c8

    add-int/2addr v6, v7

    .line 197
    invoke-static {v0, v7, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_e

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    array-length v6, v6

    const v7, 0x37b3a

    add-int/2addr v6, v7

    .line 198
    invoke-static {v0, v7, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_e

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->TREASURES:[B

    const v6, 0x141d6c

    const v7, 0x141d70

    invoke-static {v0, v6, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-static {v5, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 199
    :cond_0
    const/16 v0, 0xfd4

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v5

    const/16 v0, 0x43cc

    invoke-static {v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v4

    :cond_1
    const-wide/32 v7, 0x2000000

    sub-long v11, v5, v7

    long-to-int v0, v11

    .line 200
    add-int/lit16 v11, v0, 0x4360

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v11

    const/16 v13, 0x1e0c

    invoke-static {v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v13

    if-nez v13, :cond_2

    return-object v4

    :cond_2
    sub-long v13, v11, v7

    long-to-int v13, v13

    .line 201
    if-eqz v2, :cond_d

    array-length v14, v2

    const v15, 0x18000

    if-ne v14, v15, :cond_d

    if-eqz v9, :cond_d

    array-length v14, v9

    const/16 v4, 0x400

    if-ne v14, v4, :cond_d

    if-eqz v10, :cond_d

    array-length v14, v10

    if-ne v14, v4, :cond_d

    if-eqz v3, :cond_d

    array-length v4, v3

    const/16 v14, 0x60

    if-ge v4, v14, :cond_3

    goto/16 :goto_9

    .line 202
    :cond_3
    const/16 v4, 0x30

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v14

    const/16 v4, 0xc10

    invoke-static {v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v4

    if-eqz v4, :cond_4

    const-wide/32 v18, 0x2000000

    sub-long v7, v14, v18

    long-to-int v7, v7

    goto :goto_0

    :cond_4
    const/4 v7, 0x0

    .line 203
    :goto_0
    const/16 v8, 0x990

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v21

    const-wide/16 v23, 0x480

    sub-long v8, v21, v23

    const v10, 0xa088

    invoke-static {v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v21

    if-eqz v21, :cond_5

    move-wide/from16 v22, v11

    const-wide/32 v18, 0x2000000

    sub-long v10, v8, v18

    long-to-int v10, v10

    goto :goto_1

    :cond_5
    move-wide/from16 v22, v11

    const/4 v10, 0x0

    .line 204
    :goto_1
    add-int/lit8 v11, v0, 0x44

    invoke-static {v1, v0, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v18

    add-int/lit16 v12, v13, 0x1e0c

    invoke-static {v1, v13, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v12

    move-wide/from16 v24, v8

    add-int/lit16 v8, v13, 0x135c

    add-int/lit16 v9, v13, 0x15ac

    invoke-static {v1, v8, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    add-int/lit16 v9, v13, 0xf80

    add-int/lit16 v13, v13, 0x1050

    invoke-static {v1, v9, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    const/high16 v13, 0x10000

    move-wide/from16 v27, v14

    const v14, 0x18000

    invoke-static {v2, v13, v14}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    const/16 v14, 0x60

    invoke-static {v3, v14}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v14

    add-int/lit16 v0, v0, 0x3046

    invoke-static {v1, v11, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v15

    if-eqz v21, :cond_6

    goto :goto_2

    :cond_6
    const-wide/16 v24, 0x0

    :goto_2
    move-wide/from16 v29, v24

    if-eqz v21, :cond_7

    const v0, 0x9c18

    add-int/2addr v0, v10

    const v3, 0x9c1a

    add-int/2addr v3, v10

    invoke-static {v1, v0, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object/from16 v17, v0

    goto :goto_3

    :cond_7
    const/16 v17, 0x0

    :goto_3
    if-eqz v21, :cond_8

    const v0, 0x9e2c

    add-int/2addr v0, v10

    const v3, 0x9e3c

    add-int/2addr v3, v10

    invoke-static {v1, v0, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object/from16 v24, v0

    goto :goto_4

    :cond_8
    const/16 v24, 0x0

    :goto_4
    if-eqz v21, :cond_9

    const v0, 0xa084

    add-int/2addr v0, v10

    const v3, 0xa088

    add-int/2addr v10, v3

    invoke-static {v1, v0, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object/from16 v19, v0

    goto :goto_5

    :cond_9
    const/16 v19, 0x0

    :goto_5
    const v0, 0x8000

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v21

    const/16 v0, 0x9b4

    aget-byte v0, v1, v0

    and-int/lit16 v11, v0, 0xff

    if-eqz v4, :cond_a

    add-int/lit8 v0, v7, 0x4

    add-int/lit8 v2, v7, 0x8

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object/from16 v31, v0

    goto :goto_6

    :cond_a
    const/16 v31, 0x0

    :goto_6
    if-eqz v4, :cond_b

    add-int/lit16 v0, v7, 0x5c8

    add-int/lit16 v2, v7, 0x9d0

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object/from16 v32, v0

    goto :goto_7

    :cond_b
    const/16 v32, 0x0

    :goto_7
    if-eqz v4, :cond_c

    const/4 v0, 0x1

    new-array v0, v0, [B

    add-int/lit16 v7, v7, 0xc0c

    aget-byte v1, v1, v7

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    move-object/from16 v33, v0

    goto :goto_8

    :cond_c
    const/16 v33, 0x0

    :goto_8
    const-wide/16 v25, 0x0

    move-wide v0, v5

    move-wide/from16 v2, v22

    move-object/from16 v4, v18

    move-object v5, v12

    move-object v6, v8

    move-object v7, v9

    move-object v8, v13

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v20, v11

    move-object v11, v14

    move-object v12, v15

    move-wide/from16 v22, v27

    move-wide/from16 v13, v29

    move-object/from16 v15, v17

    move-object/from16 v16, v24

    move-object/from16 v17, v19

    move-object/from16 v18, v21

    move/from16 v19, v20

    move-wide/from16 v20, v22

    move-object/from16 v22, v31

    move-object/from16 v23, v32

    move-object/from16 v24, v33

    invoke-static/range {v0 .. v26}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->decode(JJ[B[B[B[B[B[B[B[B[BJ[B[B[B[BIJ[B[B[BJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    move-result-object v0

    return-object v0

    .line 201
    :cond_d
    :goto_9
    const/4 v0, 0x0

    return-object v0

    .line 198
    :cond_e
    :goto_a
    const/4 v0, 0x0

    return-object v0
.end method

.method private static exact(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 38
    new-array v0, p3, [B

    .line 39
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    .line 40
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

    .line 41
    if-eqz v4, :cond_1

    array-length v5, v4

    if-ge v5, v3, :cond_0

    goto :goto_1

    .line 42
    :cond_0
    invoke-static {v4, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 39
    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    .line 41
    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 44
    :cond_2
    return-object v0
.end method

.method private static fraction(IZ)F
    .locals 2

    .line 192
    and-int/lit8 p0, p0, 0x1f

    int-to-float v0, p0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    const/16 p0, 0x10

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    int-to-float p0, p0

    sub-float/2addr v0, p0

    return v0
.end method

.method public static half([BI)I
    .locals 1

    .line 46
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

    .line 51
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    new-instance v1, Ljava/lang/String;

    const/16 v2, 0xa

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v0, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "FF5ADVANCE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x4

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v4, 0xc

    invoke-direct {v1, p0, v4, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 52
    const-string v2, "BZ5E"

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

    .line 51
    :goto_0
    return v0
.end method

.method private static ram(JI)Z
    .locals 4

    .line 49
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

.method private static reference([BI)I
    .locals 0

    .line 191
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide p0

    long-to-int p0, p0

    const p1, 0xfffffff

    and-int/2addr p0, p1

    const/high16 p1, 0x8000000

    and-int/2addr p1, p0

    if-eqz p1, :cond_0

    const/high16 p1, -0x10000000

    or-int/2addr p0, p1

    :cond_0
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

    .line 32
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->pair:Ljava/lang/reflect/Constructor;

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

    .line 33
    :cond_0
    return-void
.end method

.method private static requiredVram([B[B)I
    .locals 17

    .line 144
    move-object/from16 v0, p0

    const/4 v1, 0x0

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v2

    and-int/lit8 v2, v2, 0x40

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v1

    .line 145
    :goto_0
    move v4, v1

    move v5, v4

    :goto_1
    const/16 v6, 0x80

    if-ge v4, v6, :cond_b

    .line 146
    mul-int/lit8 v6, v4, 0x8

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v7

    add-int/lit8 v8, v6, 0x2

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v8

    add-int/lit8 v6, v6, 0x4

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v6

    ushr-int/lit8 v9, v7, 0xe

    ushr-int/lit8 v10, v8, 0xe

    .line 147
    const/4 v11, 0x3

    if-eq v9, v11, :cond_a

    and-int/lit16 v12, v7, 0x100

    if-nez v12, :cond_1

    and-int/lit16 v12, v7, 0x200

    if-nez v12, :cond_a

    :cond_1
    ushr-int/lit8 v12, v7, 0xa

    and-int/2addr v11, v12

    const/4 v12, 0x2

    if-ne v11, v12, :cond_2

    goto/16 :goto_6

    .line 148
    :cond_2
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->SHAPES:[[[I

    aget-object v11, v11, v9

    aget-object v11, v11, v10

    aget v11, v11, v1

    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->SHAPES:[[[I

    aget-object v9, v13, v9

    aget-object v9, v9, v10

    aget v9, v9, v3

    and-int/lit16 v8, v8, 0x1ff

    and-int/lit16 v10, v7, 0xff

    .line 149
    const/16 v13, 0x100

    if-lt v8, v13, :cond_3

    add-int/lit16 v8, v8, -0x200

    :cond_3
    const/16 v13, 0xa0

    if-lt v10, v13, :cond_4

    add-int/lit16 v10, v10, -0x100

    .line 150
    :cond_4
    and-int/lit16 v14, v7, 0x300

    const/16 v15, 0x300

    if-ne v14, v15, :cond_5

    mul-int/lit8 v16, v11, 0x2

    goto :goto_2

    :cond_5
    move/from16 v16, v11

    :goto_2
    if-ne v14, v15, :cond_6

    mul-int/lit8 v14, v9, 0x2

    goto :goto_3

    :cond_6
    move v14, v9

    .line 151
    :goto_3
    const/16 v15, 0xf0

    if-ge v8, v15, :cond_a

    if-ge v10, v13, :cond_a

    add-int v8, v8, v16

    if-lez v8, :cond_a

    add-int/2addr v10, v14

    if-gtz v10, :cond_7

    goto :goto_6

    .line 152
    :cond_7
    and-int/lit16 v7, v7, 0x2000

    if-eqz v7, :cond_8

    goto :goto_4

    :cond_8
    move v12, v3

    :goto_4
    and-int/lit16 v6, v6, 0x3ff

    add-int/lit8 v7, v12, -0x1

    not-int v7, v7

    and-int/2addr v6, v7

    const/16 v7, 0x20

    if-eqz v2, :cond_9

    div-int/lit8 v8, v11, 0x8

    mul-int/2addr v8, v12

    goto :goto_5

    :cond_9
    move v8, v7

    .line 153
    :goto_5
    div-int/lit8 v9, v9, 0x8

    sub-int/2addr v9, v3

    mul-int/2addr v9, v8

    add-int/2addr v6, v9

    div-int/lit8 v11, v11, 0x8

    mul-int/2addr v11, v12

    add-int/2addr v6, v11

    mul-int/2addr v6, v7

    const v7, 0x8000

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 145
    :cond_a
    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 155
    :cond_b
    return v5
.end method

.method private signatures(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    const-wide/32 v0, 0x80000a0

    const/16 v2, 0x1e

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    array-length v0, v0

    const-wide/32 v1, 0x80908c8

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 56
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    array-length v0, v0

    const-wide/32 v1, 0x8037b3a

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->TREASURES:[B

    array-length v0, v0

    const-wide/32 v1, 0x8141d6c

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 57
    return-void
.end method

.method public static signedHalf([BI)I
    .locals 0

    .line 47
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private verify(Ljava/util/Map;J)Z
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;J)Z"
        }
    .end annotation

    .line 59
    move-object v0, p0

    move-object/from16 v1, p1

    const-wide/32 v2, 0x80000a0

    const/16 v4, 0x1e

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    if-eqz v5, :cond_5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    array-length v5, v5

    const-wide/32 v9, 0x80908c8

    invoke-static {v1, v9, v10, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    if-eqz v5, :cond_5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    array-length v5, v5

    const-wide/32 v11, 0x8037b3a

    invoke-static {v1, v11, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    if-eqz v5, :cond_5

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->TREASURES:[B

    array-length v5, v5

    const-wide/32 v13, 0x8141d6c

    invoke-static {v1, v13, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_2

    .line 60
    :cond_0
    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->header([B)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ENGINE:[B

    array-length v3, v3

    invoke-static {v1, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 63
    :cond_1
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->IAN:[B

    array-length v3, v3

    invoke-static {v1, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->TREASURES:[B

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->TREASURES:[B

    array-length v3, v3

    invoke-static {v1, v13, v14, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 66
    :cond_2
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verified:Z

    move-wide/from16 v2, p2

    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verifiedAt:J

    return v1

    .line 64
    :cond_3
    :goto_0
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verified:Z

    iput-wide v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    const-string v1, "Different ROM version"

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return v8

    .line 61
    :cond_4
    :goto_1
    iput-boolean v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verified:Z

    iput-wide v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    const-string v1, "Different game"

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return v8

    .line 59
    :cond_5
    :goto_2
    iput-wide v6, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    const-string v1, "Connection interrupted"

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return v8
.end method

.method public static word([BI)J
    .locals 7

    .line 48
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

    .line 193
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
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;
    .locals 65

    .line 70
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verified:Z

    const/4 v7, 0x0

    if-eqz v0, :cond_1

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verifiedAt:J

    sub-long v8, v14, v8

    const-wide/32 v10, 0x3b9aca00

    cmp-long v0, v8, v10

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v7

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 71
    :goto_1
    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    cmp-long v8, v8, v3

    const-wide/32 v9, 0x2000fd4

    const-wide/32 v11, 0x2000030

    const/4 v13, 0x4

    if-nez v8, :cond_9

    .line 72
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v1, v8, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    invoke-direct {v1, v8, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    if-eqz v0, :cond_2

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signatures(Ljava/util/List;)V

    .line 73
    :cond_2
    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v8

    .line 74
    if-eqz v0, :cond_3

    invoke-direct {v1, v8, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verify(Ljava/util/Map;J)Z

    move-result v0

    if-nez v0, :cond_3

    return-object v5

    .line 75
    :cond_3
    invoke-static {v8, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    invoke-static {v8, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 76
    if-eqz v0, :cond_8

    if-nez v8, :cond_4

    goto :goto_2

    .line 77
    :cond_4
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v9

    .line 78
    const/16 v0, 0x43cc

    invoke-static {v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "Waiting for gameplay"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return-object v5

    .line 79
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v18, 0x4360

    add-long v11, v9, v18

    invoke-direct {v1, v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 80
    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 81
    if-nez v0, :cond_6

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return-object v5

    .line 82
    :cond_6
    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v11

    .line 83
    const/16 v0, 0x1e0c

    invoke-static {v11, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "Waiting for gameplay"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return-object v5

    .line 84
    :cond_7
    iput-wide v9, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-wide v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedSave:J

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v8

    iput-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedScene:J

    iput v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedVramSize:I

    iput-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    move v0, v7

    goto :goto_3

    .line 76
    :cond_8
    :goto_2
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return-object v5

    .line 86
    :cond_9
    :goto_3
    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iget-wide v10, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedSave:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedScene:J

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 87
    const-wide/32 v3, 0x200002c

    const/16 v7, 0x8

    invoke-direct {v1, v12, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 88
    const-wide/16 v3, 0x4

    move-wide/from16 v22, v14

    sub-long v13, v8, v3

    const/16 v15, 0x48

    invoke-direct {v1, v12, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/16 v25, 0x4360

    add-long v3, v8, v25

    const/4 v15, 0x4

    invoke-direct {v1, v12, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 89
    move-wide/from16 v29, v8

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    const-wide/16 v24, 0x0

    cmp-long v7, v7, v24

    const-wide/32 v24, 0xa084

    const-wide/32 v31, 0x9e2c    # 2.00057E-319

    const-wide/32 v33, 0x9c18

    if-eqz v7, :cond_a

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    add-long v8, v8, v33

    const/4 v7, 0x2

    invoke-direct {v1, v12, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    add-long v7, v7, v31

    const/16 v9, 0x10

    invoke-direct {v1, v12, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    add-long v8, v8, v24

    const/4 v15, 0x4

    invoke-direct {v1, v12, v8, v9, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 90
    :cond_a
    const/16 v8, 0x1e0c

    invoke-direct {v1, v12, v10, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v8, 0x20009b4

    const/4 v7, 0x1

    invoke-direct {v1, v12, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 91
    iget-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    const/16 v9, 0xc10

    if-eqz v8, :cond_b

    invoke-static {v5, v6, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v8

    if-eqz v8, :cond_b

    const-wide/16 v27, 0x4

    add-long v7, v5, v27

    const/4 v15, 0x4

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/16 v7, 0x5c8

    add-long/2addr v7, v5

    const/16 v15, 0x408

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/16 v7, 0xc0c

    add-long/2addr v7, v5

    const/4 v15, 0x1

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 92
    :cond_b
    iget-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    const/16 v15, 0x3002

    const-wide/16 v36, 0x44

    const/16 v9, 0xc

    if-eqz v8, :cond_c

    add-long v7, v29, v36

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x2000970

    invoke-direct {v1, v12, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x6000000

    const v15, 0x8000

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 93
    :cond_c
    const-wide/32 v7, 0x5000000

    const/16 v15, 0x400

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x7000000

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v7, 0x4000000

    const/16 v15, 0x60

    invoke-direct {v1, v12, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 94
    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedVramSize:I

    if-lez v7, :cond_d

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedVramSize:I

    move-wide/from16 v42, v10

    const-wide/32 v9, 0x6010000

    invoke-direct {v1, v12, v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    goto :goto_4

    :cond_d
    move-wide/from16 v42, v10

    .line 95
    :goto_4
    if-eqz v0, :cond_e

    invoke-direct {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signatures(Ljava/util/List;)V

    .line 96
    :cond_e
    const-wide/32 v9, 0x2000990

    const/4 v7, 0x4

    invoke-direct {v1, v12, v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v9, 0x2000030

    invoke-direct {v1, v12, v9, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const/16 v7, 0x3002

    const/16 v9, 0x400

    const-wide/32 v10, 0x2000fd0

    const/16 v8, 0x8

    invoke-direct {v1, v12, v10, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const/16 v10, 0x18

    move-wide/from16 v7, v29

    invoke-direct {v1, v12, v7, v8, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/16 v10, 0x435c

    add-long/2addr v10, v7

    const/16 v15, 0x8

    invoke-direct {v1, v12, v10, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/16 v44, 0x7f2

    move-wide/from16 v46, v10

    add-long v9, v42, v44

    invoke-direct {v1, v12, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 97
    invoke-direct {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v12

    .line 98
    if-eqz v0, :cond_f

    move-wide/from16 v44, v5

    move-wide/from16 v5, v22

    invoke-direct {v1, v12, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->verify(Ljava/util/Map;J)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v2, 0x0

    return-object v2

    :cond_f
    move-wide/from16 v44, v5

    move-wide/from16 v5, v22

    .line 99
    :cond_10
    const/16 v0, 0x48

    invoke-static {v12, v13, v14, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    const/16 v13, 0x18

    invoke-static {v12, v7, v8, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v13

    const/4 v14, 0x4

    invoke-static {v12, v3, v4, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v3

    move-wide/from16 v14, v46

    const/16 v4, 0x8

    invoke-static {v12, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v11

    .line 100
    const-wide/32 v14, 0x200002c

    invoke-static {v12, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v14

    move-wide/from16 v22, v5

    const-wide/32 v4, 0x2000030

    const/4 v6, 0x4

    invoke-static {v12, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v15

    move-object v4, v15

    .line 101
    const-wide/32 v5, 0x2000fd0

    const/16 v15, 0x8

    invoke-static {v12, v5, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    const/16 v6, 0x1e0c

    move-object/from16 v46, v2

    move-wide/from16 v1, v42

    :try_start_1
    invoke-static {v12, v1, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v6

    move-wide/from16 v42, v1

    invoke-static {v12, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 102
    if-eqz v0, :cond_41

    if-eqz v13, :cond_41

    if-eqz v3, :cond_41

    if-eqz v11, :cond_41

    if-eqz v5, :cond_41

    if-eqz v6, :cond_41

    if-eqz v1, :cond_41

    if-eqz v14, :cond_41

    if-nez v4, :cond_11

    move-object/from16 v4, p0

    move-object/from16 v5, v46

    goto/16 :goto_23

    .line 103
    :cond_11
    const/4 v15, 0x4

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v29
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    cmp-long v14, v29, v44

    const-string v2, "Entering area"

    if-nez v14, :cond_40

    const/4 v14, 0x0

    :try_start_2
    invoke-static {v4, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v29

    cmp-long v4, v29, v44

    if-nez v4, :cond_40

    const/4 v4, 0x4

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v29

    cmp-long v4, v29, v7

    if-nez v4, :cond_40

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v29

    cmp-long v3, v29, v42

    if-nez v3, :cond_40

    const/4 v3, 0x4

    invoke-static {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v4

    cmp-long v4, v4, v42

    if-nez v4, :cond_40

    aget-byte v4, v0, v3

    const/4 v3, 0x0

    aget-byte v5, v13, v3

    if-ne v4, v5, :cond_40

    const/4 v3, 0x5

    aget-byte v3, v0, v3

    const/4 v4, 0x1

    aget-byte v5, v13, v4

    move-object v4, v12

    if-ne v3, v5, :cond_40

    .line 104
    const/16 v3, 0x7f2

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v3

    const/4 v5, 0x0

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v11

    if-ne v3, v11, :cond_3f

    const/16 v3, 0x7f4

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v3

    const/4 v5, 0x2

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v1

    if-eq v3, v1, :cond_12

    move-object/from16 v4, p0

    move-object v1, v2

    move-object/from16 v5, v46

    goto/16 :goto_22

    .line 107
    :cond_12
    move-object v1, v13

    const-wide/32 v12, 0x5000000

    const/16 v3, 0x400

    invoke-static {v4, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/32 v11, 0x7000000

    invoke-static {v4, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v3

    const-wide/32 v11, 0x4000000

    const/16 v13, 0x60

    invoke-static {v4, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v14

    const/16 v11, 0x135c

    const/16 v12, 0x15ac

    invoke-static {v6, v11, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    const/16 v11, 0xf80

    const/16 v12, 0x1050

    invoke-static {v6, v11, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v29

    const-wide/32 v11, 0x20009b4

    const/4 v15, 0x1

    invoke-static {v4, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v11

    .line 108
    if-eqz v5, :cond_3e

    if-eqz v3, :cond_3e

    if-eqz v14, :cond_3e

    if-nez v11, :cond_13

    move-object/from16 v4, p0

    move-object/from16 v5, v46

    goto/16 :goto_21

    .line 109
    :cond_13
    move-object/from16 v18, v13

    const-wide/32 v12, 0x2000990

    const/4 v15, 0x4

    invoke-static {v4, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    .line 110
    if-nez v12, :cond_14

    const-wide/16 v1, 0x0

    move-object/from16 v13, p0

    :try_start_3
    iput-wide v1, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v1, v46

    :try_start_4
    iput-object v1, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const/4 v1, 0x0

    return-object v1

    .line 140
    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    move-object/from16 v1, v46

    :goto_5
    move-object v5, v1

    goto/16 :goto_20

    .line 111
    :cond_14
    move-object/from16 v13, p0

    move-object/from16 v30, v5

    move-object/from16 v5, v46

    const/4 v15, 0x0

    :try_start_5
    invoke-static {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v47

    const-wide/16 v49, 0x480

    move-object/from16 v51, v11

    sub-long v11, v47, v49

    .line 112
    const/16 v15, 0x7f2

    invoke-static {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v15

    move-object/from16 v47, v0

    const/16 v19, 0x0

    aget-byte v0, v1, v19

    and-int/lit16 v0, v0, 0xff

    move-object/from16 v48, v1

    const/4 v1, 0x5

    if-ne v0, v1, :cond_15

    const/4 v0, 0x5

    if-lt v15, v0, :cond_15

    const/16 v0, 0x223

    if-ge v15, v0, :cond_15

    const/16 v0, 0x7f4

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v0

    if-ne v15, v0, :cond_15

    const/4 v0, 0x1

    goto :goto_6

    :cond_15
    const/4 v0, 0x0

    .line 113
    :goto_6
    if-eqz v0, :cond_16

    const v1, 0xa088

    invoke-static {v11, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v1

    if-nez v1, :cond_16

    const-wide/16 v3, 0x0

    iput-wide v3, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v2, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 114
    :cond_16
    if-eqz v0, :cond_18

    iget-boolean v1, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v1, :cond_18

    move-object/from16 v49, v2

    move-wide/from16 v1, v44

    const/16 v15, 0xc10

    invoke-static {v1, v2, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v44

    if-eqz v44, :cond_17

    const-wide/16 v44, 0x5c8

    move-wide/from16 v52, v9

    add-long v9, v1, v44

    const/16 v15, 0x408

    invoke-static {v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_8

    :cond_17
    move-wide/from16 v52, v9

    goto :goto_7

    :cond_18
    move-object/from16 v49, v2

    move-wide/from16 v52, v9

    move-wide/from16 v1, v44

    :goto_7
    const/4 v9, 0x0

    :goto_8
    if-eqz v0, :cond_19

    iget-boolean v10, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v10, :cond_19

    const/16 v10, 0xc10

    invoke-static {v1, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v15

    if-eqz v15, :cond_19

    move-object/from16 v44, v9

    const-wide/16 v27, 0x4

    add-long v9, v1, v27

    const/4 v15, 0x4

    invoke-static {v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_9

    :cond_19
    move-object/from16 v44, v9

    const/4 v9, 0x0

    :goto_9
    if-eqz v0, :cond_1a

    iget-boolean v10, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v10, :cond_1a

    const/16 v10, 0xc10

    invoke-static {v1, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v45

    if-eqz v45, :cond_1a

    const-wide/16 v45, 0xc0c

    move-object/from16 v50, v9

    add-long v9, v1, v45

    const/4 v15, 0x1

    invoke-static {v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_a

    :cond_1a
    move-object/from16 v50, v9

    const/4 v9, 0x0

    .line 115
    :goto_a
    if-eqz v0, :cond_1b

    move-wide/from16 v54, v11

    iget-wide v10, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    cmp-long v10, v10, v54

    if-nez v10, :cond_1c

    add-long v10, v54, v24

    const/4 v15, 0x4

    invoke-static {v4, v10, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v10

    goto :goto_b

    :cond_1b
    move-wide/from16 v54, v11

    :cond_1c
    const/4 v10, 0x0

    .line 116
    :goto_b
    if-eqz v0, :cond_1d

    move-object v11, v9

    move-object/from16 v41, v10

    iget-wide v9, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    cmp-long v9, v9, v54

    if-nez v9, :cond_1e

    add-long v9, v54, v33

    const/4 v12, 0x2

    invoke-static {v4, v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_c

    :cond_1d
    move-object v11, v9

    move-object/from16 v41, v10

    :cond_1e
    const/4 v9, 0x0

    :goto_c
    if-eqz v0, :cond_1f

    move-object v12, v9

    iget-wide v9, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    cmp-long v9, v9, v54

    if-nez v9, :cond_20

    add-long v9, v54, v31

    const/16 v15, 0x10

    invoke-static {v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_d

    :cond_1f
    move-object v12, v9

    :cond_20
    const/4 v9, 0x0

    .line 117
    :goto_d
    if-eqz v0, :cond_21

    iget-boolean v15, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v15, :cond_21

    move-object/from16 v35, v11

    const-wide/32 v10, 0x6000000

    const v15, 0x8000

    invoke-static {v4, v10, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v10

    goto :goto_e

    :cond_21
    move-object/from16 v35, v11

    const/4 v10, 0x0

    .line 118
    :goto_e
    if-eqz v0, :cond_22

    iget-boolean v11, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v11, :cond_22

    move-object v11, v9

    move-object/from16 v56, v10

    add-long v9, v7, v36

    const/16 v15, 0x3002

    invoke-static {v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_f

    :cond_22
    move-object v11, v9

    move-object/from16 v56, v10

    const/4 v9, 0x0

    :goto_f
    if-eqz v0, :cond_23

    iget-boolean v10, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v10, :cond_23

    move-object/from16 v57, v9

    const-wide/32 v9, 0x2000970

    const/16 v15, 0xc

    invoke-static {v4, v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    goto :goto_10

    :cond_23
    move-object/from16 v57, v9

    const/4 v9, 0x0

    .line 119
    :goto_10
    if-eqz v0, :cond_24

    const v15, 0x8000

    goto :goto_11

    :cond_24
    invoke-static {v3, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->requiredVram([B[B)I

    move-result v15

    :goto_11
    iget v10, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedVramSize:I

    .line 120
    if-nez v10, :cond_25

    move-object/from16 v58, v9

    const/4 v4, 0x0

    new-array v9, v4, [B

    move-object v4, v9

    move-object/from16 v59, v11

    move-object v9, v12

    goto :goto_12

    :cond_25
    move-object/from16 v58, v9

    move-object/from16 v59, v11

    move-object v9, v12

    const-wide/32 v11, 0x6010000

    invoke-static {v4, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 121
    :goto_12
    if-nez v4, :cond_26

    const-wide/16 v1, 0x0

    iput-wide v1, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v5, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 122
    :cond_26
    if-gt v15, v10, :cond_28

    if-eqz v0, :cond_27

    iget-boolean v11, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v11, :cond_28

    iget-wide v11, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    cmp-long v11, v11, v54

    if-eqz v11, :cond_27

    goto :goto_13

    .line 134
    :cond_27
    move v10, v0

    move-wide/from16 v33, v1

    move-object/from16 v60, v3

    move-object/from16 v21, v9

    move-object v12, v13

    move-object/from16 v62, v14

    move v3, v15

    move-object/from16 v28, v50

    move-object/from16 v24, v56

    move-object/from16 v9, v58

    move-object/from16 v0, v59

    move-object v14, v4

    goto/16 :goto_19

    .line 123
    :cond_28
    :goto_13
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    if-le v15, v10, :cond_29

    move-object/from16 v60, v3

    move-object v12, v4

    const-wide/32 v3, 0x6010000

    invoke-direct {v13, v11, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    goto :goto_14

    :cond_29
    move-object/from16 v60, v3

    move-object v12, v4

    .line 124
    :goto_14
    if-eqz v0, :cond_2a

    iget-boolean v3, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-nez v3, :cond_2a

    add-long v3, v7, v36

    move-object/from16 v61, v9

    const/16 v9, 0x3002

    invoke-direct {v13, v11, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0x2000970

    const/16 v9, 0xc

    invoke-direct {v13, v11, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0x6000000

    const v9, 0x8000

    invoke-direct {v13, v11, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const/16 v3, 0xc10

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v4

    if-eqz v4, :cond_2b

    move-object/from16 v62, v14

    move v9, v15

    const-wide/16 v3, 0x4

    add-long v14, v1, v3

    const/4 v3, 0x4

    invoke-direct {v13, v11, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    move v3, v9

    const-wide/16 v63, 0x5c8

    add-long v14, v1, v63

    const/16 v9, 0x408

    invoke-direct {v13, v11, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/16 v14, 0xc0c

    add-long/2addr v14, v1

    const/4 v9, 0x1

    invoke-direct {v13, v11, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    goto :goto_15

    :cond_2a
    move-object/from16 v61, v9

    :cond_2b
    move-object/from16 v62, v14

    move v3, v15

    .line 125
    :goto_15
    if-eqz v0, :cond_2c

    iget-wide v14, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    cmp-long v14, v14, v54

    if-eqz v14, :cond_2c

    add-long v14, v54, v33

    const/4 v4, 0x2

    invoke-direct {v13, v11, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    add-long v14, v54, v31

    const/16 v4, 0x10

    invoke-direct {v13, v11, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    add-long v14, v54, v24

    const/4 v4, 0x4

    invoke-direct {v13, v11, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    .line 126
    :cond_2c
    const/4 v4, 0x2

    invoke-direct {v13, v11, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    move-wide/from16 v14, v52

    const/4 v4, 0x4

    invoke-direct {v13, v11, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    move/from16 v45, v10

    const-wide/32 v9, 0x2000fd4

    invoke-direct {v13, v11, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    const-wide/32 v9, 0x2000030

    invoke-direct {v13, v11, v9, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->request(Ljava/util/List;JI)V

    move-wide v9, v14

    .line 127
    invoke-direct {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v4

    move/from16 v11, v45

    if-le v3, v11, :cond_2d

    const-wide/32 v11, 0x6010000

    invoke-static {v4, v11, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v11
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_16

    :cond_2d
    move-object v11, v12

    .line 128
    :goto_16
    if-eqz v0, :cond_2f

    :try_start_6
    iget-boolean v12, v13, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-nez v12, :cond_2f

    add-long v14, v7, v36

    const/16 v12, 0x3002

    invoke-static {v4, v14, v15, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12

    const-wide/32 v14, 0x2000970

    move-object/from16 v37, v12

    const/16 v12, 0xc

    invoke-static {v4, v14, v15, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v14

    const-wide/32 v12, 0x6000000

    const v15, 0x8000

    invoke-static {v4, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12

    const/16 v13, 0xc10

    invoke-static {v1, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->ram(JI)Z

    move-result v13

    if-eqz v13, :cond_2e

    const-wide/16 v38, 0x5c8

    move-object/from16 v40, v12

    add-long v12, v1, v38

    const/16 v15, 0x408

    invoke-static {v4, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12

    move-object/from16 v35, v12

    const-wide/16 v27, 0x4

    add-long v12, v1, v27

    const/4 v15, 0x4

    invoke-static {v4, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12

    const-wide/16 v27, 0xc0c

    move-object/from16 v36, v12

    add-long v12, v1, v27

    const/4 v15, 0x1

    invoke-static {v4, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    move-object/from16 v44, v35

    move-object/from16 v50, v36

    move-object/from16 v35, v12

    goto :goto_17

    :cond_2e
    move-object/from16 v40, v12

    goto :goto_17

    .line 140
    :catch_2
    move-exception v0

    move-object/from16 v4, p0

    goto/16 :goto_24

    .line 129
    :cond_2f
    move-object/from16 v40, v56

    move-object/from16 v37, v57

    move-object/from16 v14, v58

    :goto_17
    if-eqz v0, :cond_30

    move-object/from16 v12, p0

    move-object/from16 v28, v14

    :try_start_7
    iget-wide v13, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    cmp-long v13, v13, v54

    if-eqz v13, :cond_31

    add-long v13, v54, v33

    const/4 v15, 0x2

    invoke-static {v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v13

    add-long v14, v54, v31

    move-object/from16 v31, v13

    const/16 v13, 0x10

    invoke-static {v4, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v13

    add-long v14, v54, v24

    move-object/from16 v24, v13

    const/4 v13, 0x4

    invoke-static {v4, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v14

    move-object/from16 v41, v14

    move-object/from16 v59, v24

    goto :goto_18

    :cond_30
    move-object/from16 v12, p0

    move-object/from16 v28, v14

    .line 130
    :cond_31
    move-object/from16 v31, v61

    :goto_18
    const/4 v13, 0x2

    invoke-static {v4, v7, v8, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v14

    const/4 v13, 0x4

    invoke-static {v4, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    move v10, v0

    move-wide/from16 v33, v1

    const-wide/32 v0, 0x2000fd4

    invoke-static {v4, v0, v1, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    const-wide/32 v1, 0x2000030

    invoke-static {v4, v1, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->exact(Ljava/util/Map;JI)[B

    move-result-object v1

    .line 131
    if-eqz v11, :cond_3d

    if-eqz v14, :cond_3d

    if-eqz v9, :cond_3d

    if-eqz v0, :cond_3d

    if-nez v1, :cond_32

    move-object v4, v12

    goto/16 :goto_1f

    .line 132
    :cond_32
    const/4 v2, 0x0

    aget-byte v4, v14, v2

    aget-byte v13, v48, v2

    if-ne v4, v13, :cond_3c

    const/4 v2, 0x1

    aget-byte v4, v14, v2

    aget-byte v2, v48, v2

    if-ne v4, v2, :cond_3c

    const/4 v2, 0x0

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v4

    const/16 v2, 0x7f2

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v2

    if-ne v4, v2, :cond_3c

    const/4 v2, 0x2

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v2

    const/16 v4, 0x7f4

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v4

    if-ne v2, v4, :cond_3c

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v13

    cmp-long v0, v13, v7

    if-nez v0, :cond_3c

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v0

    cmp-long v0, v0, v33

    if-eqz v0, :cond_33

    move-object v4, v12

    move-object/from16 v1, v49

    goto/16 :goto_1e

    :cond_33
    move-object v14, v11

    move-object/from16 v9, v28

    move-object/from16 v21, v31

    move-object/from16 v57, v37

    move-object/from16 v24, v40

    move-object/from16 v28, v50

    move-object/from16 v0, v59

    .line 134
    :goto_19
    if-eqz v10, :cond_35

    if-eqz v57, :cond_34

    if-eqz v9, :cond_34

    if-eqz v21, :cond_34

    if-eqz v0, :cond_34

    if-eqz v24, :cond_34

    if-nez v41, :cond_35

    :cond_34
    const-wide/16 v1, 0x0

    iput-wide v1, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v5, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 135
    :cond_35
    if-eqz v10, :cond_38

    const/4 v1, 0x0

    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v16

    const-wide/16 v1, 0x46

    add-long/2addr v1, v7

    cmp-long v1, v16, v1

    if-nez v1, :cond_37

    const/4 v1, 0x4

    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v16

    const-wide/16 v1, 0x1046

    add-long/2addr v1, v7

    cmp-long v1, v16, v1

    if-nez v1, :cond_37

    const/16 v1, 0x8

    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v1

    const-wide/16 v16, 0x2046

    add-long v16, v7, v16

    cmp-long v1, v1, v16

    if-nez v1, :cond_37

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->word([BI)J

    move-result-wide v1

    cmp-long v1, v1, v42

    if-eqz v1, :cond_36

    goto :goto_1a

    :cond_36
    move-object/from16 v1, v49

    goto :goto_1b

    :cond_37
    :goto_1a
    const-wide/16 v1, 0x0

    iput-wide v1, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    move-object/from16 v1, v49

    iput-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    :cond_38
    move-object/from16 v1, v49

    .line 136
    :goto_1b
    iput v3, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedVramSize:I

    iput-boolean v10, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedLocal:Z

    if-eqz v10, :cond_39

    move-wide/from16 v2, v54

    iput-wide v2, v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRenderer:J

    goto :goto_1c

    :cond_39
    move-wide/from16 v2, v54

    .line 137
    :goto_1c
    move-object/from16 v4, v47

    array-length v9, v4

    const/4 v11, 0x4

    invoke-static {v4, v11, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    if-eqz v10, :cond_3a

    goto :goto_1d

    :cond_3a
    const-wide/16 v2, 0x0

    :goto_1d
    const/4 v9, 0x0

    aget-byte v9, v51, v9
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    and-int/lit16 v9, v9, 0xff

    move/from16 v25, v9

    move-object v11, v6

    move-wide/from16 v15, v22

    move-wide/from16 v26, v33

    move-wide v6, v7

    move-wide/from16 v8, v42

    move-object v10, v4

    move-object/from16 v12, v18

    move-object/from16 v4, p0

    move-object/from16 v13, v29

    move-wide/from16 v31, v15

    move-object/from16 v17, v62

    move-object/from16 v15, v30

    move-object/from16 v16, v60

    move-object/from16 v18, v57

    move-wide/from16 v19, v2

    move-object/from16 v22, v0

    move-object/from16 v23, v41

    move-object/from16 v29, v44

    move-object/from16 v30, v35

    :try_start_8
    invoke-static/range {v6 .. v32}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->decode(JJ[B[B[B[B[B[B[B[B[BJ[B[B[B[BIJ[B[B[BJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;

    move-result-object v0

    .line 138
    if-nez v0, :cond_3b

    const-wide/16 v2, 0x0

    iput-wide v2, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 139
    :cond_3b
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->statusString:Ljava/lang/String;

    iput-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    return-object v0

    .line 140
    :catch_3
    move-exception v0

    move-object v4, v12

    goto :goto_24

    .line 132
    :cond_3c
    move-object v4, v12

    move-object/from16 v1, v49

    :goto_1e
    const-wide/16 v2, 0x0

    iput-wide v2, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 131
    :cond_3d
    move-object v4, v12

    :goto_1f
    const-wide/16 v1, 0x0

    iput-wide v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 140
    :catch_4
    move-exception v0

    :goto_20
    move-object v4, v13

    goto :goto_24

    .line 108
    :cond_3e
    move-object/from16 v4, p0

    move-object/from16 v5, v46

    :goto_21
    const-wide/16 v1, 0x0

    iput-wide v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 104
    :cond_3f
    move-object/from16 v4, p0

    move-object v1, v2

    move-object/from16 v5, v46

    goto :goto_22

    .line 103
    :cond_40
    move-object/from16 v4, p0

    move-object v1, v2

    move-object/from16 v5, v46

    .line 105
    :goto_22
    const-wide/16 v2, 0x0

    iput-wide v2, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 102
    :cond_41
    move-object/from16 v4, p0

    move-object/from16 v5, v46

    :goto_23
    const-wide/16 v1, 0x0

    iput-wide v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    const/4 v1, 0x0

    return-object v1

    .line 140
    :catch_5
    move-exception v0

    goto :goto_24

    :catch_6
    move-exception v0

    move-object/from16 v4, p0

    move-object/from16 v5, v46

    goto :goto_24

    :catch_7
    move-exception v0

    move-object v4, v1

    move-object v5, v2

    :goto_24
    const-wide/16 v1, 0x0

    iput-wide v1, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->cachedRoot:J

    iput-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1
.end method
