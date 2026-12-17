.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;
.super Ljava/lang/Object;
.source "FinalFantasyVIState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;
    }
.end annotation


# static fields
.field public static final ACTIVE_ACTOR_COUNT:I = 0x18

.field public static final ACTOR_BASE:I = 0x867

.field public static final ACTOR_COUNT:I = 0x30

.field public static final ACTOR_SIZE:I = 0x29

.field private static final EUROPE_SIGNATURES:[[B

.field private static final EUROPE_SIGNATURE_OFFSETS:[I

.field public static final LAYOUT_SIZE:I = 0xc000

.field public static final RAM_SIZE:I = 0x4000

.field private static final SHAPES:[[[I

.field private static final SIGNATURES:[[B

.field private static final SIGNATURE_OFFSETS:[I


# instance fields
.field private final client:Ljava/lang/Object;

.field private europe:Z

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

    .line 15
    const v0, 0x15b10

    const v1, 0x13a0b0

    const v2, 0x13d5e4

    const v3, 0x13eb1c

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURE_OFFSETS:[I

    .line 16
    const-string v0, "f0b5f8f72bfb0004000c194943185a7d"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "f0b5fcf751ff27480178032001402648"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "0023344c2078617809020843f0520004"

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v3

    const-string v4, "f0b557464e464546e0b43b4f381c2c30"

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v5

    filled-new-array {v0, v1, v3, v5}, [[B

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURES:[[B

    .line 17
    const v0, 0x15b80

    const v1, 0x13ba78

    const v3, 0x13f224

    const v5, 0x14075c

    filled-new-array {v3, v5, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURE_OFFSETS:[I

    .line 18
    const-string v0, "f0b5f8f7edf80004000c194943185a7d"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v0

    const-string v1, "f0b5fcf7c7fe27480178032001402648"

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->hex(Ljava/lang/String;)[B

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[B

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURES:[[B

    .line 119
    const/16 v0, 0x8

    filled-new-array {v0, v0}, [I

    move-result-object v1

    const/16 v2, 0x10

    filled-new-array {v2, v2}, [I

    move-result-object v3

    const/16 v4, 0x20

    filled-new-array {v4, v4}, [I

    move-result-object v5

    const/16 v6, 0x40

    filled-new-array {v6, v6}, [I

    move-result-object v7

    filled-new-array {v1, v3, v5, v7}, [[I

    move-result-object v1

    filled-new-array {v2, v0}, [I

    move-result-object v3

    filled-new-array {v4, v0}, [I

    move-result-object v5

    filled-new-array {v4, v2}, [I

    move-result-object v7

    filled-new-array {v6, v4}, [I

    move-result-object v8

    filled-new-array {v3, v5, v7, v8}, [[I

    move-result-object v3

    filled-new-array {v0, v2}, [I

    move-result-object v5

    filled-new-array {v0, v4}, [I

    move-result-object v0

    filled-new-array {v2, v4}, [I

    move-result-object v2

    filled-new-array {v4, v6}, [I

    move-result-object v4

    filled-new-array {v5, v0, v2, v4}, [[I

    move-result-object v0

    filled-new-array {v1, v3, v0}, [[[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SHAPES:[[[I

    return-void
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
    const-string v0, "Waiting for Final Fantasy VI"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->client:Ljava/lang/Object;

    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->pair:Ljava/lang/reflect/Constructor;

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

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->read:Ljava/lang/reflect/Method;

    .line 30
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

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->client:Ljava/lang/Object;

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

.method private static camera([B[BIIZ)I
    .locals 1

    .line 85
    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->signedHalf([BI)I

    move-result p0

    const/4 p2, 0x0

    if-eqz p4, :cond_0

    const/16 v0, 0x20

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    add-int/2addr p0, v0

    mul-int/lit8 p3, p3, 0x4

    add-int/lit8 p3, p3, 0x10

    if-eqz p4, :cond_1

    const/4 p2, 0x2

    :cond_1
    add-int/2addr p3, p2

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result p1

    and-int/lit16 p1, p1, 0x1ff

    .line 86
    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->phase(II)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method private static decode([B[B[B[B[B[B[B[BZJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;
    .locals 44

    .line 89
    move-object/from16 v1, p0

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    const/16 v0, 0x1f64

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v0

    and-int/lit16 v14, v0, 0x1ff

    const/16 v0, 0x82

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v0

    and-int/lit16 v15, v0, 0x1ff

    .line 90
    invoke-static/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->nativeField([B)Z

    move-result v0

    .line 91
    const/4 v2, 0x1

    const/4 v3, 0x0

    move v5, v2

    move v4, v3

    :goto_0
    const/4 v6, 0x3

    if-ge v4, v6, :cond_1

    mul-int/lit8 v6, v4, 0x2

    add-int/lit16 v10, v6, 0x86

    aget-byte v10, v1, v10

    and-int/lit16 v10, v10, 0xff

    invoke-static {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->dimension(IZ)Z

    move-result v10

    if-eqz v10, :cond_0

    add-int/lit16 v6, v6, 0x87

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->dimension(IZ)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v2

    goto :goto_1

    :cond_0
    move v6, v3

    :goto_1
    and-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 92
    :cond_1
    array-length v4, v9

    const/16 v10, 0x7120

    if-lt v4, v10, :cond_2

    const/16 v4, 0x27d4

    aget-byte v4, v9, v4

    and-int/lit16 v4, v4, 0xff

    goto :goto_2

    :cond_2
    const/4 v4, -0x1

    :goto_2
    move v12, v4

    .line 93
    const/16 v4, 0xf0

    if-eqz v0, :cond_4

    if-ltz v12, :cond_3

    if-ne v12, v2, :cond_4

    :cond_3
    const/16 v11, 0x4c

    aget-byte v11, v1, v11

    and-int/2addr v11, v4

    if-eqz v11, :cond_4

    if-eqz v5, :cond_4

    if-ne v14, v15, :cond_4

    if-lt v14, v6, :cond_4

    const/16 v5, 0x1b0

    if-ge v14, v5, :cond_4

    move v5, v2

    goto :goto_3

    :cond_4
    move v5, v3

    .line 94
    :goto_3
    const/4 v11, 0x5

    const/4 v13, 0x4

    const/16 v4, 0x80

    const/4 v2, 0x2

    if-ge v14, v6, :cond_7

    if-ne v12, v11, :cond_5

    if-ne v14, v2, :cond_7

    goto :goto_4

    :cond_5
    if-eq v12, v2, :cond_6

    if-eq v12, v6, :cond_6

    if-ne v12, v13, :cond_7

    :cond_6
    if-ge v14, v2, :cond_7

    :goto_4
    array-length v11, v9

    if-lt v11, v10, :cond_7

    const/16 v10, 0x7105

    aget-byte v10, v9, v10

    const/4 v11, 0x7

    and-int/2addr v10, v11

    if-ne v10, v11, :cond_7

    const/16 v10, 0x7100

    aget-byte v11, v9, v10

    and-int/2addr v11, v4

    if-nez v11, :cond_7

    aget-byte v10, v9, v10

    and-int/lit8 v10, v10, 0xf

    if-eqz v10, :cond_7

    .line 96
    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v10

    and-int/2addr v10, v4

    if-nez v10, :cond_7

    invoke-static {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0xf00

    if-eqz v10, :cond_7

    const/16 v24, 0x1

    goto :goto_5

    :cond_7
    move/from16 v24, v3

    .line 97
    :goto_5
    if-nez v5, :cond_9

    if-eqz v24, :cond_8

    goto :goto_6

    :cond_8
    move/from16 v23, v3

    goto :goto_7

    :cond_9
    :goto_6
    const/16 v23, 0x1

    .line 98
    :goto_7
    if-eqz v24, :cond_c

    if-ne v12, v2, :cond_a

    const/16 v10, 0xdf

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x41800000    # 16.0f

    div-float/2addr v10, v11

    const/16 v4, 0xe1

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v11

    :goto_8
    move v11, v10

    move v10, v4

    goto :goto_a

    :cond_a
    if-ne v14, v2, :cond_b

    const v4, 0x7ffff

    goto :goto_9

    :cond_b
    const v4, 0xfffff

    :goto_9
    const/16 v10, 0x33

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->word([BI)J

    move-result-wide v10

    long-to-int v10, v10

    and-int/2addr v10, v4

    int-to-float v10, v10

    const/high16 v11, 0x43800000    # 256.0f

    div-float/2addr v10, v11

    const/16 v11, 0x37

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->word([BI)J

    move-result-wide v6

    long-to-int v6, v6

    and-int/2addr v4, v6

    int-to-float v4, v4

    const/high16 v6, 0x43800000    # 256.0f

    div-float/2addr v4, v6

    goto :goto_8

    :cond_c
    const/high16 v4, 0x7fc00000    # Float.NaN

    move v10, v4

    move v11, v10

    .line 99
    :goto_a
    const/16 v4, 0x8

    new-array v7, v4, [I

    move v6, v3

    :goto_b
    if-ge v6, v13, :cond_e

    if-ge v6, v2, :cond_d

    move/from16 v21, v3

    goto :goto_c

    :cond_d
    add-int/lit8 v21, v6, -0x1

    :goto_c
    mul-int/lit8 v22, v6, 0x2

    mul-int/lit8 v21, v21, 0x8

    add-int/lit8 v13, v21, 0x5c

    invoke-static {v1, v8, v13, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->camera([B[BIIZ)I

    move-result v13

    aput v13, v7, v22

    const/4 v13, 0x1

    add-int/lit8 v22, v22, 0x1

    add-int/lit8 v3, v21, 0x60

    invoke-static {v1, v8, v3, v6, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->camera([B[BIIZ)I

    move-result v3

    aput v3, v7, v22

    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    const/4 v13, 0x4

    goto :goto_b

    .line 100
    :cond_e
    aget v3, v7, v2

    const/4 v6, 0x3

    aget v13, v7, v6

    const/16 v6, 0x803

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v6

    .line 101
    if-eqz v5, :cond_10

    const/16 v2, 0x7b0

    if-ge v6, v2, :cond_10

    rem-int/lit8 v2, v6, 0x29

    if-nez v2, :cond_10

    add-int/lit16 v2, v6, 0x867

    aget-byte v4, v1, v2

    move/from16 v28, v6

    const/16 v6, 0x80

    and-int/2addr v4, v6

    if-eqz v4, :cond_f

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    add-int/lit8 v6, v2, 0x3

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v6

    const/16 v27, 0x8

    add-int/lit8 v6, v6, 0x8

    add-int/2addr v6, v3

    move/from16 v29, v3

    const/16 v3, 0x5c

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->signedHalf([BI)I

    move-result v3

    sub-int/2addr v6, v3

    int-to-float v3, v6

    add-int/lit8 v2, v2, 0x6

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v2

    add-int/2addr v2, v13

    const/16 v6, 0x60

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->signedHalf([BI)I

    move-result v6

    sub-int/2addr v2, v6

    add-int/lit8 v2, v2, -0x20

    int-to-float v2, v2

    move-object/from16 v30, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct {v4, v3, v2, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;-><init>(FFILcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$1;)V

    goto :goto_e

    :cond_f
    move/from16 v29, v3

    goto :goto_d

    :cond_10
    move/from16 v29, v3

    move/from16 v28, v6

    :goto_d
    move-object/from16 v30, v7

    .line 103
    const/4 v4, 0x0

    :goto_e
    if-eqz v24, :cond_12

    float-to-double v2, v11

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    add-int/lit8 v2, v2, -0x78

    float-to-double v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v3, v6

    add-int/lit8 v3, v3, -0x50

    const/4 v6, 0x2

    if-ne v12, v6, :cond_11

    const/16 v6, 0xe7

    aget-byte v6, v1, v6

    and-int/lit8 v6, v6, 0x20

    if-nez v6, :cond_11

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct {v4, v11, v10, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;-><init>(FFILcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$1;)V

    move/from16 v29, v2

    move/from16 v22, v3

    move-object/from16 v42, v4

    goto :goto_f

    :cond_11
    const/4 v6, 0x0

    .line 104
    move/from16 v29, v2

    move/from16 v22, v3

    move-object/from16 v42, v4

    goto :goto_f

    .line 103
    :cond_12
    const/4 v6, 0x0

    move-object/from16 v42, v4

    move/from16 v22, v13

    .line 104
    :goto_f
    const/4 v2, 0x3

    new-array v3, v2, [I

    new-array v4, v2, [I

    .line 105
    if-eqz v5, :cond_15

    new-array v6, v2, [[B

    const/4 v7, 0x0

    :goto_10
    if-ge v7, v2, :cond_14

    mul-int/lit8 v2, v7, 0x2

    add-int/lit16 v13, v2, 0x86

    aget-byte v13, v1, v13

    and-int/lit16 v13, v13, 0xff

    const/16 v17, 0x1

    add-int/lit8 v13, v13, 0x1

    add-int/lit16 v2, v2, 0x87

    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, 0x1

    aput v13, v3, v7

    aput v2, v4, v7

    mul-int v1, v13, v2

    new-array v1, v1, [B

    aput-object v1, v6, v7

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v2, :cond_13

    move/from16 v31, v2

    mul-int/lit16 v2, v7, 0x4000

    mul-int/lit16 v9, v1, 0x100

    add-int/2addr v2, v9

    aget-object v9, v6, v7

    move-object/from16 v32, v6

    mul-int v6, v1, v13

    move/from16 v43, v10

    move-object/from16 v10, p1

    invoke-static {v10, v2, v9, v6, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v9, p6

    move/from16 v2, v31

    move-object/from16 v6, v32

    move/from16 v10, v43

    goto :goto_11

    :cond_13
    move-object/from16 v32, v6

    move/from16 v43, v10

    move-object/from16 v10, p1

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v9, p6

    move/from16 v10, v43

    const/4 v2, 0x3

    goto :goto_10

    :cond_14
    move-object/from16 v32, v6

    move/from16 v43, v10

    move-object/from16 v2, v32

    goto :goto_12

    :cond_15
    move/from16 v43, v10

    move-object v2, v6

    .line 106
    :goto_12
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_20

    const/4 v1, 0x0

    :goto_13
    const/16 v5, 0x80

    if-ge v1, v5, :cond_20

    .line 107
    mul-int/lit8 v5, v1, 0x8

    move-object/from16 v7, p4

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v6

    add-int/lit8 v9, v5, 0x2

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v9

    const/4 v10, 0x4

    add-int/2addr v5, v10

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v35

    ushr-int/lit8 v5, v6, 0xe

    ushr-int/lit8 v25, v9, 0xe

    .line 108
    const/4 v10, 0x3

    if-eq v5, v10, :cond_1e

    and-int/lit16 v10, v6, 0x100

    if-nez v10, :cond_17

    and-int/lit16 v10, v6, 0x200

    if-nez v10, :cond_16

    goto :goto_14

    :cond_16
    move/from16 v25, v11

    const/16 v20, 0x3

    goto/16 :goto_17

    :cond_17
    :goto_14
    ushr-int/lit8 v10, v6, 0xa

    const/16 v20, 0x3

    and-int/lit8 v10, v10, 0x3

    const/4 v7, 0x2

    if-ne v10, v7, :cond_18

    move/from16 v25, v11

    goto/16 :goto_17

    .line 109
    :cond_18
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SHAPES:[[[I

    aget-object v7, v7, v5

    aget-object v7, v7, v25

    const/4 v10, 0x0

    aget v38, v7, v10

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SHAPES:[[[I

    aget-object v5, v7, v5

    aget-object v5, v5, v25

    const/4 v7, 0x1

    aget v39, v5, v7

    and-int/lit16 v5, v9, 0x1ff

    and-int/lit16 v10, v6, 0xff

    const/16 v7, 0x100

    if-lt v5, v7, :cond_19

    add-int/lit16 v5, v5, -0x200

    :cond_19
    const/16 v7, 0xa0

    if-lt v10, v7, :cond_1a

    add-int/lit16 v10, v10, -0x100

    .line 110
    :cond_1a
    and-int/lit16 v7, v6, 0x300

    move/from16 v25, v11

    const/16 v11, 0x300

    if-ne v7, v11, :cond_1b

    mul-int/lit8 v31, v38, 0x2

    goto :goto_15

    :cond_1b
    move/from16 v31, v38

    :goto_15
    if-ne v7, v11, :cond_1c

    mul-int/lit8 v7, v39, 0x2

    goto :goto_16

    :cond_1c
    move/from16 v7, v39

    :goto_16
    const/16 v11, 0xf0

    if-ge v5, v11, :cond_1f

    const/16 v11, 0xa0

    if-ge v10, v11, :cond_1f

    add-int v31, v5, v31

    if-lez v31, :cond_1f

    add-int/2addr v7, v10

    if-gtz v7, :cond_1d

    goto :goto_17

    .line 111
    :cond_1d
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    move-object/from16 v31, v7

    move/from16 v32, v1

    move/from16 v33, v6

    move/from16 v34, v9

    move/from16 v36, v5

    move/from16 v37, v10

    move/from16 v40, v29

    move/from16 v41, v22

    invoke-direct/range {v31 .. v41}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;-><init>(IIIIIIIIII)V

    invoke-interface {v13, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 108
    :cond_1e
    move/from16 v20, v10

    move/from16 v25, v11

    .line 106
    :cond_1f
    :goto_17
    add-int/lit8 v1, v1, 0x1

    move/from16 v11, v25

    goto/16 :goto_13

    :cond_20
    move/from16 v25, v11

    .line 113
    const/4 v1, 0x0

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    and-int/lit16 v1, v5, 0x1f07

    const/16 v5, 0x1100

    const/16 v6, 0xa

    if-ne v1, v5, :cond_21

    const/16 v1, 0x8

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    const/16 v1, 0x8d

    if-ne v5, v1, :cond_21

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    const/16 v5, 0x808

    if-ne v1, v5, :cond_21

    const/16 v1, 0xc

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    const/16 v5, 0x1f0a

    if-ne v1, v5, :cond_21

    const/16 v31, 0x1

    goto :goto_18

    :cond_21
    const/16 v31, 0x0

    .line 114
    :goto_18
    if-ne v12, v6, :cond_22

    if-nez v31, :cond_22

    const/16 v32, 0x1

    goto :goto_19

    :cond_22
    const/16 v32, 0x0

    .line 115
    :goto_19
    const/4 v1, 0x6

    if-eq v12, v1, :cond_24

    if-gez v12, :cond_23

    const/4 v1, 0x0

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    and-int/lit16 v1, v5, 0x1f07

    const/16 v5, 0x1600

    if-ne v1, v5, :cond_23

    const/16 v1, 0x8

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    const/16 v5, 0x560c

    if-ne v1, v5, :cond_23

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    const/16 v5, 0x5408

    if-ne v1, v5, :cond_23

    goto :goto_1a

    :cond_23
    const/16 v27, 0x0

    goto :goto_1b

    :cond_24
    :goto_1a
    const/16 v27, 0x1

    .line 116
    :goto_1b
    const/4 v1, 0x0

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    const/16 v6, 0x80

    and-int/2addr v5, v6

    if-nez v5, :cond_27

    if-eqz v0, :cond_25

    if-eqz v23, :cond_27

    :cond_25
    const/4 v0, 0x2

    if-lt v12, v0, :cond_26

    const/4 v0, 0x5

    if-gt v12, v0, :cond_26

    if-nez v24, :cond_26

    goto :goto_1c

    :cond_26
    move/from16 v33, v1

    goto :goto_1d

    :cond_27
    :goto_1c
    const/16 v33, 0x1

    .line 117
    :goto_1d
    new-instance v34, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    move-object/from16 v0, v34

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    move/from16 v19, v28

    move-object/from16 v6, p3

    move-object/from16 v18, v30

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v26, v43

    move-object/from16 v10, p7

    move/from16 v21, v25

    move/from16 v11, p8

    move/from16 v20, v12

    move-object/from16 v30, v13

    move-wide/from16 v12, p9

    move/from16 v16, v29

    move/from16 v17, v22

    move/from16 v22, v26

    move/from16 v25, v31

    move/from16 v26, v32

    move/from16 v28, v33

    move-object/from16 v29, v42

    invoke-direct/range {v0 .. v30}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;-><init>([B[[B[I[I[B[B[B[B[B[BZJIIII[IIIFFZZZZZZLcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;Ljava/util/List;)V

    return-object v34
.end method

.method public static decodeCaptured([B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;
    .locals 7

    .line 120
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->decodeCaptured([B[B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    move-result-object p0

    return-object p0
.end method

.method public static decodeCaptured([B[B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;
    .locals 15

    .line 122
    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    const/4 v6, 0x0

    if-eqz v0, :cond_a

    array-length v7, v0

    const/16 v8, 0xbe

    if-lt v7, v8, :cond_a

    if-eqz v1, :cond_a

    array-length v7, v1

    const/high16 v9, 0x40000

    if-ne v7, v9, :cond_a

    const/16 v7, 0xa0

    invoke-static {p0, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->header([B)Z

    move-result v7

    if-nez v7, :cond_0

    goto/16 :goto_6

    .line 123
    :cond_0
    const/16 v7, 0xaf

    aget-byte v7, v0, v7

    const/16 v8, 0x50

    const/4 v9, 0x0

    if-ne v7, v8, :cond_1

    const/4 v7, 0x1

    move v8, v7

    goto :goto_0

    :cond_1
    move v8, v9

    :goto_0
    array-length v7, v0

    if-eqz v8, :cond_2

    const/high16 v10, 0x1000000

    goto :goto_1

    :cond_2
    const/high16 v10, 0x800000

    :goto_1
    if-eq v7, v10, :cond_3

    return-object v6

    :cond_3
    if-eqz v8, :cond_4

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURE_OFFSETS:[I

    goto :goto_2

    :cond_4
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURE_OFFSETS:[I

    :goto_2
    if-eqz v8, :cond_5

    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURES:[[B

    goto :goto_3

    :cond_5
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURES:[[B

    .line 124
    :goto_3
    nop

    :goto_4
    array-length v11, v10

    if-ge v9, v11, :cond_7

    aget-object v11, v10, v9

    aget v12, v7, v9

    aget v13, v7, v9

    aget-object v14, v10, v9

    array-length v14, v14

    add-int/2addr v13, v14

    invoke-static {p0, v12, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v12

    invoke-static {v11, v12}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v11

    if-nez v11, :cond_6

    return-object v6

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 125
    :cond_7
    if-eqz v2, :cond_9

    array-length v0, v2

    const v7, 0x18000

    if-ne v0, v7, :cond_9

    if-eqz v3, :cond_9

    array-length v0, v3

    const/16 v7, 0x400

    if-ne v0, v7, :cond_9

    if-eqz v4, :cond_9

    array-length v0, v4

    if-ne v0, v7, :cond_9

    if-eqz v5, :cond_9

    array-length v0, v5

    const/16 v7, 0x60

    if-ge v0, v7, :cond_8

    goto :goto_5

    .line 126
    :cond_8
    const/16 v0, 0x4000

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const/high16 v6, 0x10000

    const v9, 0x1c000

    invoke-static {v1, v6, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    move-object/from16 v7, p2

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->normalizedContext([BZ)[B

    move-result-object v7

    const v9, 0xb5d0

    const v10, 0xb5d8

    invoke-static {v1, v9, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v9

    const-wide/16 v10, 0x0

    move-object v1, v6

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object v6, v7

    move-object v7, v9

    move-wide v9, v10

    invoke-static/range {v0 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->decode([B[B[B[B[B[B[B[BZJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    move-result-object v0

    return-object v0

    .line 125
    :cond_9
    :goto_5
    return-object v6

    .line 122
    :cond_a
    :goto_6
    return-object v6
.end method

.method private static dimension(IZ)Z
    .locals 1

    .line 82
    const/16 v0, 0xf

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1f

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_1

    if-nez p1, :cond_0

    const/16 p1, 0x7f

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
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

    .line 37
    new-array v0, p3, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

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

    if-eqz v4, :cond_1

    array-length v5, v4

    if-ge v5, v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v4, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v2, v2, 0x400

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public static half([BI)I
    .locals 1

    .line 39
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

    .line 42
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    array-length v1, p0

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1

    new-instance v1, Ljava/lang/String;

    const/16 v2, 0xa

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v0, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "FF6ADVANCE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v3, 0xc

    const/4 v4, 0x4

    invoke-direct {v1, p0, v3, v4, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "BZ6E"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v3, v4, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "BZ6P"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x1c

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private static hex(Ljava/lang/String;)[B
    .locals 5

    .line 31
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static nativeField([B)Z
    .locals 8

    .line 76
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x87

    if-nez v1, :cond_4

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0xf00

    if-nez v1, :cond_0

    goto :goto_2

    .line 78
    :cond_0
    const/16 v1, 0x18

    const/16 v2, 0x1a

    const/16 v3, 0x1e

    const/16 v4, 0x16

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    const/4 v2, 0x1

    filled-new-array {v0, v0, v0, v2}, [I

    move-result-object v3

    .line 79
    move v4, v0

    :goto_0
    const/4 v5, 0x4

    if-ge v4, v5, :cond_3

    mul-int/lit8 v5, v4, 0x2

    add-int/lit8 v5, v5, 0x8

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result v5

    ushr-int/lit8 v6, v5, 0x8

    and-int/lit8 v6, v6, 0x1f

    aget v7, v1, v4

    if-ne v6, v7, :cond_2

    ushr-int/lit8 v6, v5, 0x2

    and-int/lit8 v6, v6, 0x3

    aget v7, v3, v4

    if-ne v6, v7, :cond_2

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    .line 80
    :cond_3
    return v2

    .line 76
    :cond_4
    :goto_2
    return v0
.end method

.method private static normalizedContext([BZ)[B
    .locals 3

    .line 129
    if-eqz p0, :cond_2

    array-length v0, p0

    const v1, 0x8000

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    if-nez p1, :cond_1

    return-object p0

    .line 132
    :cond_1
    new-array p1, v1, [B

    const/16 v0, 0x27d0

    const/16 v1, 0x30

    const/16 v2, 0x27e4

    invoke-static {p0, v2, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x3070

    const/16 v1, 0x138

    const/16 v2, 0x3090

    invoke-static {p0, v2, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x20

    const/16 v1, 0x7100

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    .line 129
    :cond_2
    :goto_0
    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method

.method private static phase(II)I
    .locals 0

    .line 83
    sub-int/2addr p0, p1

    and-int/lit16 p0, p0, 0x1ff

    const/16 p1, 0x100

    if-lt p0, p1, :cond_0

    add-int/lit16 p0, p0, -0x200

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

    .line 33
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->pair:Ljava/lang/reflect/Constructor;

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

.method private static same([BI[BII)Z
    .locals 4

    .line 74
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p4, :cond_1

    add-int v2, p1, v1

    aget-byte v2, p0, v2

    add-int v3, p3, v1

    aget-byte v3, p2, v3

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private signatures(Ljava/util/List;)V
    .locals 6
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

    .line 43
    const-wide/32 v0, 0x80000a0

    const/16 v2, 0x1e

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURES:[[B

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURE_OFFSETS:[I

    aget v1, v1, v0

    int-to-long v1, v1

    const-wide/32 v3, 0x8000000

    add-long/2addr v1, v3

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURES:[[B

    aget-object v5, v5, v0

    array-length v5, v5

    invoke-direct {p0, p1, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURE_OFFSETS:[I

    aget v1, v1, v0

    int-to-long v1, v1

    add-long/2addr v1, v3

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURES:[[B

    aget-object v3, v3, v0

    array-length v3, v3

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static signedHalf([BI)I
    .locals 0

    .line 40
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->half([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private verify(Ljava/util/Map;J)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;J)Z"
        }
    .end annotation

    .line 45
    const-wide/32 v0, 0x80000a0

    const/16 v2, 0x1e

    invoke-static {p1, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    const-string v1, "Connection interrupted"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    return v2

    .line 46
    :cond_0
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->header([B)Z

    move-result v3

    if-nez v3, :cond_1

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verified:Z

    const-string p1, "Different game"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    return v2

    .line 47
    :cond_1
    const/16 v3, 0xf

    aget-byte v0, v0, v3

    const/16 v3, 0x50

    const/4 v4, 0x1

    if-ne v0, v3, :cond_2

    move v0, v4

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    if-eqz v0, :cond_3

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURE_OFFSETS:[I

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURE_OFFSETS:[I

    :goto_1
    if-eqz v0, :cond_4

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->EUROPE_SIGNATURES:[[B

    goto :goto_2

    :cond_4
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->SIGNATURES:[[B

    .line 48
    :goto_2
    move v6, v2

    :goto_3
    array-length v7, v5

    if-ge v6, v7, :cond_7

    aget v7, v3, v6

    int-to-long v7, v7

    const-wide/32 v9, 0x8000000

    add-long/2addr v7, v9

    aget-object v9, v5, v6

    array-length v9, v9

    invoke-static {p1, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v7

    if-nez v7, :cond_5

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    return v2

    :cond_5
    aget-object v8, v5, v6

    invoke-static {v7, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-nez v7, :cond_6

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verified:Z

    const-string p1, "Different ROM version"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    return v2

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 49
    :cond_7
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->europe:Z

    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verified:Z

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verifiedAt:J

    return v4
.end method

.method public static word([BI)J
    .locals 7

    .line 41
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
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;
    .locals 23

    .line 53
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v13

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verified:Z

    if-eqz v0, :cond_1

    iget-wide v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verifiedAt:J

    sub-long v6, v13, v6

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

    .line 54
    :goto_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/16 v7, 0x4000

    const-wide/32 v8, 0x2000000

    invoke-direct {v1, v6, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const/16 v10, 0x60

    const-wide/32 v11, 0x4000000

    invoke-direct {v1, v6, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    .line 55
    const-wide/32 v4, 0x5000000

    const/16 v15, 0x400

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x7000000

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x200b5d0

    const/16 v15, 0x8

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    .line 56
    const v4, 0xc000

    const-wide/32 v10, 0x2010000

    invoke-direct {v1, v6, v10, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x6000000

    const v12, 0x8000

    invoke-direct {v1, v6, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x6010000

    invoke-direct {v1, v6, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    .line 57
    const/16 v15, 0x158

    const-wide/32 v4, 0x3003070

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x30027d0

    const/16 v15, 0x44

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x3007100

    const/16 v15, 0x20

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    if-eqz v0, :cond_2

    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->signatures(Ljava/util/List;)V

    .line 59
    :cond_2
    const-wide/32 v4, 0x2000081

    const/16 v15, 0xb

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x2001f63

    const/4 v15, 0x4

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x2000801

    invoke-direct {v1, v6, v4, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x4000001

    const/16 v12, 0xf

    invoke-direct {v1, v6, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    const-wide/32 v4, 0x30027d3

    const/16 v12, 0x19

    invoke-direct {v1, v6, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->request(Ljava/util/List;JI)V

    .line 60
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v4

    if-eqz v0, :cond_3

    invoke-direct {v1, v4, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->verify(Ljava/util/Map;J)Z

    move-result v0

    if-nez v0, :cond_3

    return-object v3

    .line 61
    :cond_3
    invoke-static {v4, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    const/16 v5, 0x60

    const-wide/32 v6, 0x4000000

    invoke-static {v4, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v9

    const-wide/32 v5, 0x2000081

    const/16 v7, 0xb

    invoke-static {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/32 v6, 0x2001f63

    invoke-static {v4, v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v7, 0x2000801

    invoke-static {v4, v7, v8, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v7

    const-wide/32 v10, 0x4000001

    const/16 v8, 0xf

    invoke-static {v4, v10, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v8

    const-wide/32 v10, 0x30027d3

    const/16 v12, 0x19

    invoke-static {v4, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v10

    .line 62
    const-wide/32 v11, 0x5000000

    const/16 v15, 0x400

    invoke-static {v4, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    move-object/from16 v17, v2

    const-wide/32 v2, 0x7000000

    :try_start_1
    invoke-static {v4, v2, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v2

    move-wide/from16 v18, v13

    const v3, 0xc000

    const-wide/32 v12, 0x2010000

    invoke-static {v4, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v3

    const-wide/32 v12, 0x6000000

    const v14, 0x8000

    invoke-static {v4, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12

    move-object v15, v12

    const-wide/32 v12, 0x6010000

    invoke-static {v4, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v12

    move-object/from16 v21, v15

    const/16 v13, 0x158

    const-wide/32 v14, 0x3003070

    invoke-static {v4, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const-wide/32 v14, 0x30027d0

    const/16 v1, 0x44

    :try_start_2
    invoke-static {v4, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v1

    const-wide/32 v14, 0x3007100

    move-object/from16 v22, v1

    const/16 v1, 0x20

    invoke-static {v4, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v1

    move-object/from16 v20, v1

    const/16 v1, 0x8

    const-wide/32 v14, 0x200b5d0

    invoke-static {v4, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v14

    .line 63
    if-eqz v0, :cond_b

    if-eqz v9, :cond_b

    if-eqz v5, :cond_b

    if-eqz v6, :cond_b

    if-eqz v7, :cond_b

    if-eqz v8, :cond_b

    if-eqz v10, :cond_b

    if-eqz v11, :cond_b

    if-eqz v2, :cond_b

    if-eqz v3, :cond_b

    if-eqz v21, :cond_b

    if-eqz v12, :cond_b

    if-eqz v13, :cond_b

    if-eqz v22, :cond_b

    if-eqz v20, :cond_b

    if-nez v14, :cond_4

    move-object/from16 v15, p0

    goto/16 :goto_5

    .line 64
    :cond_4
    const/16 v1, 0x82

    const/16 v4, 0xa

    const/4 v15, 0x1

    invoke-static {v0, v1, v5, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->same([BI[BII)Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 v1, 0x1f64

    const/4 v4, 0x2

    invoke-static {v0, v1, v6, v15, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->same([BI[BII)Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 v1, 0x803

    invoke-static {v0, v1, v7, v4, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->same([BI[BII)Z

    move-result v1

    if-nez v1, :cond_5

    move-object/from16 v15, p0

    goto/16 :goto_4

    .line 68
    :cond_5
    const/4 v1, 0x1

    aget-byte v4, v9, v1

    const/4 v5, 0x0

    aget-byte v6, v8, v5

    if-ne v4, v6, :cond_9

    const/4 v4, 0x7

    const/16 v5, 0x8

    invoke-static {v9, v5, v8, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->same([BI[BII)Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v4, :cond_9

    move-object/from16 v15, p0

    :try_start_3
    iget-boolean v4, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->europe:Z

    if-eqz v4, :cond_6

    const/16 v4, 0x18

    move/from16 v16, v4

    goto :goto_2

    :cond_6
    const/16 v16, 0x4

    :goto_2
    aget-byte v4, v22, v16

    iget-boolean v5, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->europe:Z

    if-eqz v5, :cond_7

    const/16 v1, 0x15

    :cond_7
    aget-byte v1, v10, v1

    if-eq v4, v1, :cond_8

    goto :goto_3

    .line 69
    :cond_8
    const v1, 0x18000

    new-array v6, v1, [B

    move-object/from16 v1, v21

    array-length v4, v1

    const/4 v5, 0x0

    invoke-static {v1, v5, v6, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v1, v12

    const/high16 v4, 0x10000

    invoke-static {v12, v5, v6, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 70
    const v1, 0x8000

    new-array v1, v1, [B

    array-length v4, v13

    const/16 v7, 0x3070

    invoke-static {v13, v5, v1, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v4, v22

    array-length v7, v4

    const/16 v8, 0x27d0

    invoke-static {v4, v5, v1, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object/from16 v4, v20

    array-length v7, v4

    const/16 v8, 0x7100

    invoke-static {v4, v5, v1, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    iget-boolean v4, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->europe:Z

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->normalizedContext([BZ)[B

    move-result-object v10

    iget-boolean v12, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->europe:Z

    move-object v4, v0

    move-object v5, v3

    move-object v7, v11

    move-object v8, v2

    move-object v11, v14

    move-wide/from16 v13, v18

    invoke-static/range {v4 .. v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->decode([B[B[B[B[B[B[B[BZJ)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;

    move-result-object v0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->statusString:Ljava/lang/String;

    iput-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    return-object v0

    .line 68
    :cond_9
    move-object/from16 v15, p0

    :goto_3
    const-string v0, "Entering area"

    iput-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1

    .line 64
    :cond_a
    move-object/from16 v15, p0

    .line 65
    :goto_4
    const-string v0, "Entering area"

    iput-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    const/4 v1, 0x0

    return-object v1

    .line 72
    :catch_0
    move-exception v0

    goto :goto_6

    .line 63
    :cond_b
    move-object/from16 v15, p0

    :goto_5
    move-object/from16 v1, v17

    :try_start_4
    iput-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    const/4 v1, 0x0

    return-object v1

    .line 72
    :catch_1
    move-exception v0

    goto :goto_7

    :catch_2
    move-exception v0

    move-object/from16 v15, p0

    goto :goto_6

    :catch_3
    move-exception v0

    move-object v15, v1

    :goto_6
    move-object/from16 v1, v17

    goto :goto_7

    :catch_4
    move-exception v0

    move-object v15, v1

    move-object v1, v2

    :goto_7
    iput-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState;->status:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v1
.end method
