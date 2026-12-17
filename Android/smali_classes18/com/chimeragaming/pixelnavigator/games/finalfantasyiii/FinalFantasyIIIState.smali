.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;
.super Ljava/lang/Object;
.source "FinalFantasyIIIState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;
    }
.end annotation


# static fields
.field private static final RAM_PAGES:[I

.field public static final RAM_SIZE:I = 0x800

.field private static final SRAM_PAGES:[I

.field public static final SRAM_SIZE:I = 0x2000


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

.field public volatile status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 14
    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->RAM_PAGES:[I

    .line 15
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->SRAM_PAGES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x10
        0x11
        0x14
        0x15
        0x16
        0x17
        0x1f
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const-string v0, "Waiting for Final Fantasy III"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;

    .line 22
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->client:Ljava/lang/Object;

    .line 23
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->pair:Ljava/lang/reflect/Constructor;

    .line 24
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->read:Ljava/lang/reflect/Method;

    .line 25
    return-void
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;
    .locals 33

    .line 72
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v0, 0x0

    if-eqz v1, :cond_18

    array-length v3, v1

    const/16 v4, 0x800

    if-ne v3, v4, :cond_18

    if-eqz v2, :cond_18

    array-length v3, v2

    const/16 v4, 0x2000

    if-eq v3, v4, :cond_0

    goto/16 :goto_f

    .line 73
    :cond_0
    const/16 v3, 0x78

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v4

    const/16 v3, 0x48

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v3

    const/16 v5, 0x2d

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v5

    const/4 v6, 0x1

    and-int/2addr v5, v6

    .line 74
    const/16 v7, 0x100

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v8

    const/16 v9, 0x101

    const/16 v10, 0x4c

    const/16 v11, 0x40

    if-eq v8, v11, :cond_1

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v8

    if-ne v8, v10, :cond_2

    :cond_1
    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v8

    const v13, 0xff2a

    if-ne v8, v13, :cond_2

    move v8, v6

    goto :goto_0

    :cond_2
    const/4 v8, 0x0

    .line 75
    :goto_0
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v7

    if-ne v7, v10, :cond_3

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v7

    const v9, 0xfb57

    if-ne v7, v9, :cond_3

    const/16 v7, 0x103

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v7

    if-ne v7, v10, :cond_3

    const/16 v7, 0x104

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v7

    const v9, 0xfb30

    if-ne v7, v9, :cond_3

    move v7, v6

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    .line 78
    :goto_1
    const/16 v9, 0xfa

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v9

    const/16 v10, 0x77

    if-eq v9, v10, :cond_4

    if-eqz v7, :cond_5

    :cond_4
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->party([B)Z

    move-result v9

    if-nez v9, :cond_6

    :cond_5
    return-object v0

    .line 79
    :cond_6
    const/4 v9, 0x4

    if-le v4, v9, :cond_7

    if-nez v7, :cond_7

    return-object v0

    .line 80
    :cond_7
    if-nez v5, :cond_8

    move v5, v6

    goto :goto_2

    :cond_8
    const/4 v5, 0x0

    :goto_2
    const/16 v0, 0x35

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v10

    const/16 v13, 0x36

    const/16 v14, 0x10

    if-ge v10, v14, :cond_9

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v10

    if-ge v10, v14, :cond_9

    move v10, v6

    goto :goto_3

    :cond_9
    const/4 v10, 0x0

    .line 81
    :goto_3
    const/16 v15, 0x33

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v12

    const/16 v14, 0x8

    if-eq v12, v6, :cond_b

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v12

    const/4 v6, 0x2

    if-eq v12, v6, :cond_b

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v6

    if-eq v6, v9, :cond_b

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v6

    if-ne v6, v14, :cond_a

    goto :goto_4

    :cond_a
    const/4 v6, 0x0

    goto :goto_5

    :cond_b
    :goto_4
    const/4 v6, 0x1

    .line 82
    :goto_5
    nop

    .line 83
    const/4 v12, 0x0

    :goto_6
    const/16 v15, 0x20

    if-ge v12, v15, :cond_d

    add-int/lit16 v15, v12, 0x3c0

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v15

    and-int/lit8 v15, v15, 0xf

    const/16 v11, 0xd

    if-ge v15, v11, :cond_c

    const/4 v11, 0x1

    goto :goto_7

    :cond_c
    add-int/lit8 v12, v12, 0x1

    const/16 v11, 0x40

    goto :goto_6

    :cond_d
    const/4 v11, 0x0

    .line 84
    :goto_7
    const/16 v12, 0xff

    if-eqz v8, :cond_e

    if-gt v4, v9, :cond_e

    if-eqz v10, :cond_e

    if-eqz v6, :cond_e

    const/16 v6, 0x37

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v6

    if-nez v6, :cond_e

    const/16 v6, 0x50

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v6

    const/16 v8, 0x80

    if-ge v6, v8, :cond_e

    if-eqz v11, :cond_e

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v6

    and-int/2addr v6, v14

    if-eqz v6, :cond_e

    const/4 v6, 0x1

    goto :goto_8

    :cond_e
    const/4 v6, 0x0

    .line 85
    :goto_8
    if-eqz v5, :cond_f

    goto :goto_9

    :cond_f
    const/16 v12, 0x3f

    :goto_9
    if-eqz v5, :cond_10

    const/16 v8, 0x27

    goto :goto_a

    :cond_10
    const/16 v8, 0x29

    :goto_a
    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v8

    and-int/2addr v8, v12

    if-eqz v5, :cond_11

    const/16 v10, 0x28

    goto :goto_b

    :cond_11
    const/16 v10, 0x2a

    :goto_b
    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v10

    and-int/2addr v10, v12

    .line 86
    add-int/lit8 v11, v8, 0x7

    and-int/2addr v11, v12

    add-int/lit8 v15, v10, 0x7

    and-int/2addr v15, v12

    .line 87
    shl-int/lit8 v17, v11, 0x4

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v0

    add-int v17, v17, v0

    add-int/lit8 v17, v17, 0x8

    shl-int/lit8 v0, v12, 0x4

    or-int/lit8 v0, v0, 0xf

    and-int v12, v17, v0

    shl-int/lit8 v9, v15, 0x4

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v13

    add-int/2addr v9, v13

    add-int/2addr v9, v14

    and-int v13, v9, v0

    .line 88
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 89
    if-eqz v6, :cond_17

    if-nez v5, :cond_17

    .line 90
    const/4 v0, 0x0

    :goto_c
    const/16 v9, 0xc

    if-ge v0, v9, :cond_16

    .line 91
    mul-int/lit8 v9, v0, 0x10

    add-int/lit16 v1, v9, 0x1000

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v20

    if-nez v20, :cond_12

    move/from16 v32, v10

    move/from16 v31, v11

    move/from16 v17, v12

    move/from16 v16, v13

    move/from16 v30, v15

    const/16 v10, 0x10

    goto :goto_d

    .line 92
    :cond_12
    move/from16 v16, v13

    add-int/lit8 v13, v1, 0x4

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v13

    move/from16 v17, v12

    add-int/lit8 v12, v1, 0x5

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v12

    move/from16 v30, v15

    add-int/lit8 v15, v1, 0x6

    invoke-static {v2, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v15

    move/from16 v31, v11

    add-int/lit8 v11, v1, 0x7

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v11

    .line 93
    move/from16 v32, v10

    const/16 v10, 0x40

    if-ge v13, v10, :cond_14

    if-ge v12, v10, :cond_14

    const/16 v10, 0x10

    if-ge v15, v10, :cond_15

    if-lt v11, v10, :cond_13

    goto :goto_d

    .line 94
    :cond_13
    mul-int/lit8 v13, v13, 0x10

    add-int v22, v13, v15

    mul-int/lit8 v12, v12, 0x10

    add-int v23, v12, v11

    .line 97
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;

    add-int/lit8 v13, v1, 0xa

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v21

    add-int/lit8 v13, v1, 0x1

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v24

    add-int/lit8 v13, v1, 0xe

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v25

    add-int/lit16 v9, v9, 0x1105

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v26

    add-int/lit8 v1, v1, 0xd

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v27

    move-object/from16 v18, v12

    move/from16 v19, v0

    move/from16 v28, v15

    move/from16 v29, v11

    invoke-direct/range {v18 .. v29}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;-><init>(IIIIIIIIIII)V

    invoke-interface {v14, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 93
    :cond_14
    const/16 v10, 0x10

    .line 90
    :cond_15
    :goto_d
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p0

    move/from16 v13, v16

    move/from16 v12, v17

    move/from16 v15, v30

    move/from16 v11, v31

    move/from16 v10, v32

    goto/16 :goto_c

    :cond_16
    move/from16 v32, v10

    move/from16 v31, v11

    move/from16 v17, v12

    move/from16 v16, v13

    move/from16 v30, v15

    goto :goto_e

    .line 89
    :cond_17
    move/from16 v32, v10

    move/from16 v31, v11

    move/from16 v17, v12

    move/from16 v16, v13

    move/from16 v30, v15

    .line 100
    :goto_e
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v9, v32

    move/from16 v10, v31

    move/from16 v11, v30

    move/from16 v12, v17

    move/from16 v13, v16

    invoke-direct/range {v0 .. v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;-><init>([B[BIIZZZIIIIIILjava/util/List;)V

    return-object v15

    .line 72
    :cond_18
    :goto_f
    return-object v0
.end method

.method private static exact(Ljava/util/Map;JI)[B
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 37
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_0

    array-length p1, p0

    if-ne p1, p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static party([B)Z
    .locals 5

    .line 65
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_2

    .line 66
    mul-int/lit8 v2, v1, 0x40

    add-int/lit16 v2, v2, 0x100

    .line 67
    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v3

    const/16 v4, 0x15

    if-gt v3, v4, :cond_1

    add-int/lit8 v3, v2, 0x1

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v3

    const/16 v4, 0x62

    if-gt v3, v4, :cond_1

    add-int/lit8 v3, v2, 0xe

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v3

    const/16 v4, 0x270f

    if-gt v3, v4, :cond_1

    add-int/lit8 v2, v2, 0xc

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v2

    if-le v2, v4, :cond_0

    goto :goto_1

    .line 65
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 67
    :cond_1
    :goto_1
    return v0

    .line 69
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static projected(Ljava/util/Map;JI[I)[B
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI[I)[B"
        }
    .end annotation

    .line 32
    new-array p3, p3, [B

    .line 33
    array-length v0, p4

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget v3, p4, v2

    int-to-long v4, v3

    const-wide/16 v6, 0x100

    mul-long/2addr v4, v6

    add-long/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_1

    array-length v5, v4

    const/16 v6, 0x100

    if-eq v5, v6, :cond_0

    goto :goto_1

    :cond_0
    mul-int/lit16 v3, v3, 0x100

    invoke-static {v4, v1, p3, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 34
    :cond_2
    return-object p3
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

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    return-void
.end method

.method public static u([BI)I
    .locals 0

    .line 62
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static word([BI)I
    .locals 1

    .line 63
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;
    .locals 18

    .line 41
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 43
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->RAM_PAGES:[I

    array-length v5, v4

    const/4 v7, 0x0

    :goto_0
    const/16 v8, 0x100

    const-wide/16 v9, 0x100

    if-ge v7, v5, :cond_0

    aget v11, v4, v7

    int-to-long v11, v11

    mul-long/2addr v11, v9

    invoke-direct {v1, v0, v11, v12, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->request(Ljava/util/List;JI)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 44
    :cond_0
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->SRAM_PAGES:[I

    array-length v5, v4

    const/4 v7, 0x0

    :goto_1
    const-wide/16 v11, 0x6000

    if-ge v7, v5, :cond_1

    aget v13, v4, v7

    int-to-long v13, v13

    mul-long/2addr v13, v9

    add-long/2addr v13, v11

    invoke-direct {v1, v0, v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->request(Ljava/util/List;JI)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 47
    :cond_1
    const-wide/16 v4, 0x2d

    const/4 v7, 0x1

    invoke-direct {v1, v0, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->request(Ljava/util/List;JI)V

    const-wide/16 v8, 0x48

    invoke-direct {v1, v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->request(Ljava/util/List;JI)V

    const-wide/16 v13, 0x78

    invoke-direct {v1, v0, v13, v14, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->request(Ljava/util/List;JI)V

    const/4 v10, 0x2

    const-wide/16 v13, 0x101

    invoke-direct {v1, v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->request(Ljava/util/List;JI)V

    .line 48
    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->read:Ljava/lang/reflect/Method;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->client:Ljava/lang/Object;

    const-wide/16 v16, 0xfa

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v15, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 49
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->RAM_PAGES:[I

    const-wide/16 v13, 0x0

    const/16 v6, 0x800

    invoke-static {v0, v13, v14, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->projected(Ljava/util/Map;JI[I)[B

    move-result-object v3

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->SRAM_PAGES:[I

    const/16 v13, 0x2000

    invoke-static {v0, v11, v12, v13, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->projected(Ljava/util/Map;JI[I)[B

    move-result-object v6

    .line 50
    invoke-static {v0, v4, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v4

    invoke-static {v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/16 v8, 0x78

    invoke-static {v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v8

    const-wide/16 v11, 0x101

    invoke-static {v0, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->exact(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 51
    if-eqz v3, :cond_a

    if-eqz v6, :cond_a

    if-eqz v4, :cond_a

    if-eqz v5, :cond_a

    if-eqz v8, :cond_a

    if-nez v0, :cond_2

    goto :goto_4

    .line 55
    :cond_2
    const/4 v9, 0x0

    aget-byte v10, v0, v9

    const/16 v9, 0x101

    aget-byte v11, v3, v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v12, "Entering area"

    if-ne v10, v11, :cond_9

    :try_start_1
    aget-byte v0, v0, v7

    const/16 v10, 0x102

    aget-byte v10, v3, v10

    if-eq v0, v10, :cond_3

    goto :goto_3

    .line 56
    :cond_3
    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->word([BI)I

    move-result v0

    const v9, 0xff2a

    if-ne v0, v9, :cond_5

    const/4 v0, 0x0

    aget-byte v4, v4, v0

    and-int/2addr v4, v7

    const/16 v9, 0x2d

    aget-byte v9, v3, v9

    and-int/2addr v7, v9

    if-ne v4, v7, :cond_4

    aget-byte v4, v5, v0

    const/16 v5, 0x48

    aget-byte v5, v3, v5

    if-ne v4, v5, :cond_4

    aget-byte v0, v8, v0

    const/16 v4, 0x78

    aget-byte v4, v3, v4

    if-eq v0, v4, :cond_5

    :cond_4
    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 57
    :cond_5
    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->decode([B[B)Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;

    move-result-object v0

    .line 58
    if-nez v0, :cond_6

    const-string v12, "Waiting for gameplay"

    goto :goto_2

    :cond_6
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->battle:Z

    if-eqz v3, :cond_7

    const-string v12, "Battle"

    goto :goto_2

    :cond_7
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Snapshot;->field:Z

    if-eqz v3, :cond_8

    const-string v12, "Live"

    :cond_8
    :goto_2
    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;

    .line 59
    return-object v0

    .line 55
    :cond_9
    :goto_3
    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 51
    :cond_a
    :goto_4
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 60
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method
