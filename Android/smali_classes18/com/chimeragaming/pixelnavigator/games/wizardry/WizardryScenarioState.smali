.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;
.super Ljava/lang/Object;
.source "WizardryScenarioState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;
    }
.end annotation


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

.field final read:Ljava/lang/reflect/Method;

.field final scenario:I

.field public volatile status:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "Waiting for Wizardry"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->status:Ljava/lang/String;

    .line 15
    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Scenario"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->client:Ljava/lang/Object;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->scenario:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Ljava/util/List;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {p2, v0}, [Ljava/lang/Class;

    move-result-object p2

    const-string v0, "readBatch"

    invoke-virtual {p1, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->read:Ljava/lang/reflect/Method;

    const-string p1, "kotlin.Pair"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-class p2, Ljava/lang/Object;

    const-class v0, Ljava/lang/Object;

    filled-new-array {p2, v0}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->pair:Ljava/lang/reflect/Constructor;

    return-void
.end method

.method static battle([BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;
    .locals 16

    .line 30
    move/from16 v0, p1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x20

    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v5, v6, :cond_b

    rsub-int v6, v3, 0x2ae

    add-int/2addr v6, v5

    aget-byte v6, p0, v6

    const/16 v7, 0xff

    and-int/lit16 v9, v6, 0xff

    if-ne v9, v7, :cond_1

    :goto_2
    goto/16 :goto_9

    :cond_1
    if-ne v0, v2, :cond_2

    const/16 v6, 0x5a

    goto :goto_3

    :cond_2
    const/16 v6, 0x4e

    :goto_3
    const/4 v8, 0x0

    if-lt v9, v6, :cond_3

    return-object v8

    :cond_3
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    mul-int/lit8 v11, v5, 0x9

    add-int/lit8 v12, v11, 0x6

    :goto_4
    add-int/lit8 v13, v11, 0xf

    const/4 v14, 0x1

    if-ge v12, v13, :cond_7

    rsub-int v13, v3, 0x390

    add-int/2addr v13, v12

    aget-byte v13, p0, v13

    and-int/2addr v13, v7

    const/4 v15, 0x5

    if-lt v13, v15, :cond_4

    goto :goto_5

    :cond_4
    rsub-int v13, v3, 0x3ba

    add-int/2addr v13, v12

    aget-byte v13, p0, v13

    and-int/2addr v13, v7

    rsub-int v15, v3, 0x3e4

    add-int/2addr v15, v12

    aget-byte v15, p0, v15

    and-int/2addr v15, v7

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v13, v15

    rsub-int v15, v3, 0x40e

    add-int/2addr v15, v12

    aget-byte v15, p0, v15

    and-int/2addr v15, v7

    rsub-int v1, v3, 0x438

    add-int/2addr v1, v12

    aget-byte v1, p0, v1

    and-int/2addr v1, v7

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v15

    if-lt v13, v14, :cond_6

    if-lt v1, v14, :cond_6

    const/16 v14, 0x7fff

    if-gt v1, v14, :cond_6

    if-le v13, v1, :cond_5

    goto :goto_6

    :cond_5
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_6
    :goto_6
    return-object v8

    :cond_7
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_2

    :cond_8
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    new-array v12, v1, [I

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    new-array v13, v8, [I

    const/4 v8, 0x0

    :goto_7
    if-ge v8, v1, :cond_9

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    aput v11, v12, v8

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    aput v11, v13, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_9
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;

    add-int/lit16 v8, v5, 0x95

    aget-byte v8, p0, v8

    and-int/2addr v7, v8

    if-nez v7, :cond_a

    move v11, v14

    goto :goto_8

    :cond_a
    const/4 v11, 0x0

    :goto_8
    move-object v8, v6

    move v10, v1

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;-><init>(IIZ[I[I)V

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_b
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public static decode([B[BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;
    .locals 24

    .line 25
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v0, :cond_15

    array-length v4, v0

    const/16 v5, 0x800

    if-ne v4, v5, :cond_15

    if-eqz v1, :cond_15

    array-length v4, v1

    const/16 v5, 0x2000

    if-eq v4, v5, :cond_0

    move-object v0, v3

    goto/16 :goto_c

    :cond_0
    const/16 v4, 0xea

    aget-byte v4, v0, v4

    and-int/lit16 v7, v4, 0xff

    const/16 v4, 0xeb

    aget-byte v4, v0, v4

    and-int/lit16 v8, v4, 0xff

    const/16 v4, 0xec

    aget-byte v4, v0, v4

    and-int/lit16 v6, v4, 0xff

    const/16 v4, 0xe9

    aget-byte v4, v0, v4

    and-int/lit16 v9, v4, 0xff

    const/16 v4, 0xb81

    aget-byte v4, v1, v4

    and-int/lit16 v10, v4, 0xff

    const/16 v4, 0x603

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x2

    if-ne v2, v5, :cond_1

    const/16 v11, 0xc

    goto :goto_0

    :cond_1
    const/16 v11, 0xa

    :goto_0
    const/4 v13, 0x1

    if-ne v4, v11, :cond_2

    move v11, v13

    goto :goto_1

    :cond_2
    const/4 v11, 0x0

    :goto_1
    if-ne v2, v5, :cond_3

    move v15, v5

    goto :goto_2

    :cond_3
    const/16 v15, 0x8

    :goto_2
    if-eq v4, v15, :cond_4

    if-nez v11, :cond_4

    return-object v3

    :cond_4
    const/16 v4, 0x13

    if-gt v7, v4, :cond_14

    if-gt v8, v4, :cond_14

    if-lt v6, v13, :cond_14

    const/4 v4, 0x6

    if-gt v6, v4, :cond_14

    const/4 v15, 0x3

    if-gt v9, v15, :cond_14

    if-lt v10, v13, :cond_14

    if-gt v10, v4, :cond_14

    const/16 v4, 0xb80

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v12, 0x14

    if-le v4, v12, :cond_5

    goto/16 :goto_b

    .line 26
    :cond_5
    if-ne v2, v5, :cond_6

    const/16 v4, 0x8a

    goto :goto_3

    :cond_6
    const/16 v4, 0x6e

    :goto_3
    if-ne v2, v5, :cond_7

    move v15, v5

    :cond_7
    new-array v5, v4, [Z

    new-array v14, v4, [Z

    new-array v3, v12, [Z

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v10, :cond_a

    add-int/lit16 v12, v13, 0xb82

    aget-byte v12, v1, v12

    and-int/lit16 v12, v12, 0xff

    move/from16 v20, v10

    const/16 v10, 0x14

    if-ge v12, v10, :cond_9

    aget-boolean v10, v3, v12

    if-eqz v10, :cond_8

    goto :goto_5

    :cond_8
    const/4 v10, 0x1

    aput-boolean v10, v3, v12

    add-int/lit8 v13, v13, 0x1

    move/from16 v10, v20

    const/16 v12, 0x14

    goto :goto_4

    :cond_9
    :goto_5
    const/4 v0, 0x0

    return-object v0

    .line 27
    :cond_a
    move/from16 v20, v10

    const/4 v10, 0x0

    :goto_6
    const/16 v12, 0x14

    if-ge v10, v12, :cond_11

    mul-int/lit8 v13, v10, 0x2

    add-int/lit16 v12, v13, 0x1fc0

    aget-byte v12, v1, v12

    and-int/lit16 v12, v12, 0xff

    add-int/lit16 v13, v13, 0x1fc1

    aget-byte v13, v1, v13

    and-int/lit16 v13, v13, 0xff

    const/16 v17, 0x8

    shl-int/lit8 v13, v13, 0x8

    or-int/2addr v12, v13

    mul-int/lit8 v13, v10, 0x60

    add-int/lit16 v13, v13, 0x6400

    if-eq v12, v13, :cond_b

    const/4 v13, 0x0

    return-object v13

    :cond_b
    const/4 v13, 0x0

    add-int/lit16 v12, v12, -0x6000

    add-int/lit8 v18, v12, 0x53

    aget-byte v13, v1, v18

    and-int/lit16 v13, v13, 0xff

    move/from16 v22, v9

    const/16 v9, 0x8

    if-le v13, v9, :cond_c

    const/4 v0, 0x0

    return-object v0

    :cond_c
    const/4 v9, 0x0

    :goto_7
    if-ge v9, v13, :cond_10

    add-int/lit8 v21, v12, 0x4b

    add-int v21, v21, v9

    move/from16 v23, v13

    aget-byte v13, v1, v21

    and-int/lit16 v13, v13, 0xff

    if-lt v13, v4, :cond_d

    const/4 v0, 0x0

    return-object v0

    :cond_d
    aget-boolean v21, v3, v10

    if-eqz v21, :cond_e

    const/16 v19, 0x1

    aput-boolean v19, v5, v13

    goto :goto_8

    :cond_e
    const/16 v19, 0x1

    :goto_8
    move-object/from16 v21, v3

    aget-byte v3, v1, v12

    and-int/lit16 v3, v3, 0xff

    if-ne v3, v15, :cond_f

    aput-boolean v19, v14, v13

    :cond_f
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, v21

    move/from16 v13, v23

    goto :goto_7

    :cond_10
    move-object/from16 v21, v3

    const/16 v19, 0x1

    add-int/lit8 v10, v10, 0x1

    move/from16 v9, v22

    goto :goto_6

    .line 28
    :cond_11
    move/from16 v22, v9

    const/4 v3, 0x2

    if-ne v2, v3, :cond_12

    const/16 v3, 0x6e79

    goto :goto_9

    :cond_12
    const/16 v3, 0x6de0

    :goto_9
    add-int/lit16 v3, v3, -0x6000

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    if-eqz v11, :cond_13

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->battle([BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    move-result-object v0

    move-object v12, v0

    goto :goto_a

    :cond_13
    const/4 v12, 0x0

    :goto_a
    add-int/lit8 v0, v3, 0x40

    invoke-static {v1, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v13

    const/16 v0, 0x1500

    const/16 v2, 0x1600

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v16

    move-object v0, v5

    move-object v5, v4

    move/from16 v9, v22

    move/from16 v10, v20

    move-object v1, v14

    move-object v14, v0

    move-object v15, v1

    invoke-direct/range {v5 .. v16}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;-><init>(IIIIIZLcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;[B[Z[Z[B)V

    return-object v4

    .line 25
    :cond_14
    :goto_b
    const/4 v0, 0x0

    return-object v0

    :cond_15
    move-object v0, v3

    :goto_c
    return-object v0
.end method

.method static size([BI)Z
    .locals 0

    .line 17
    if-eqz p0, :cond_0

    array-length p0, p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method range(Ljava/util/List;JI)V
    .locals 4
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

    .line 16
    nop

    :goto_0
    if-lez p4, :cond_0

    long-to-int v0, p2

    and-int/lit16 v0, v0, 0xff

    rsub-int v0, v0, 0x100

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    int-to-long v1, v0

    add-long/2addr p2, v1

    sub-int/2addr p4, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readNative()Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;
    .locals 21

    .line 19
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v4, 0xe9

    const/4 v6, 0x4

    invoke-virtual {v1, v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v7, 0x600

    invoke-virtual {v1, v0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v9, 0x6b80

    const/16 v11, 0x8

    invoke-virtual {v1, v0, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v9, 0x6400

    const/16 v11, 0x780

    invoke-virtual {v1, v0, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v9, 0x7fc0

    const/16 v11, 0x28

    invoke-virtual {v1, v0, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->scenario:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_0

    const-wide/16 v11, 0x6e79

    goto :goto_0

    :cond_0
    const-wide/16 v11, 0x6de0

    :goto_0
    const/16 v9, 0x40

    invoke-virtual {v1, v0, v11, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v11, 0x7500

    const/16 v9, 0x100

    invoke-virtual {v1, v0, v11, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v11, 0x95

    invoke-virtual {v1, v0, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->scenario:I

    if-ne v9, v10, :cond_1

    const-wide/16 v11, 0x2ae

    goto :goto_1

    :cond_1
    const-wide/16 v11, 0x28e

    :goto_1
    invoke-virtual {v1, v0, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->scenario:I

    if-ne v6, v10, :cond_2

    const-wide/16 v9, 0x390

    goto :goto_2

    :cond_2
    const-wide/16 v9, 0x370

    :goto_2
    const/16 v6, 0xd2

    invoke-virtual {v1, v0, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v9, 0xec

    const/4 v6, 0x1

    invoke-virtual {v1, v0, v9, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    const-wide/16 v11, 0x603

    invoke-virtual {v1, v0, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->range(Ljava/util/List;JI)V

    .line 20
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->read:Ljava/lang/reflect/Method;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->client:Ljava/lang/Object;

    const-wide/16 v14, 0xfa

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    filled-new-array {v0, v14}, [Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v6, v13, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    const/16 v13, 0x800

    new-array v13, v13, [B

    const/16 v14, 0x2000

    new-array v14, v14, [B

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const/4 v11, 0x0

    if-eqz v16, :cond_7

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Long;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    if-nez v12, :cond_3

    :goto_4
    const-wide/16 v11, 0x603

    goto :goto_3

    :cond_3
    :goto_5
    array-length v9, v12

    if-ge v11, v9, :cond_6

    int-to-long v9, v11

    add-long v9, v17, v9

    const-wide/16 v19, 0x800

    cmp-long v16, v9, v19

    if-gez v16, :cond_4

    long-to-int v9, v9

    aget-byte v10, v12, v11

    aput-byte v10, v13, v9

    goto :goto_6

    :cond_4
    const-wide/16 v19, 0x6000

    cmp-long v16, v9, v19

    if-ltz v16, :cond_5

    const-wide/32 v19, 0x8000

    cmp-long v16, v9, v19

    if-gez v16, :cond_5

    long-to-int v9, v9

    add-int/lit16 v9, v9, -0x6000

    aget-byte v10, v12, v11

    aput-byte v10, v14, v9

    :cond_5
    :goto_6
    add-int/lit8 v11, v11, 0x1

    const-wide/16 v9, 0xec

    goto :goto_5

    :cond_6
    const-wide/16 v9, 0xec

    goto :goto_4

    .line 21
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    const-string v12, "getFirst"

    new-array v15, v11, [Ljava/lang/Class;

    invoke-virtual {v10, v12, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    new-array v12, v11, [Ljava/lang/Object;

    invoke-virtual {v10, v9, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    const-string v15, "getSecond"

    new-array v7, v11, [Ljava/lang/Class;

    invoke-virtual {v12, v15, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v8, v11, [Ljava/lang/Object;

    invoke-virtual {v7, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->size([BI)Z

    move-result v7

    if-nez v7, :cond_8

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->status:Ljava/lang/String;

    return-object v3

    :cond_8
    const-wide/16 v7, 0x600

    goto :goto_7

    .line 22
    :cond_9
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const-wide/16 v4, 0x600

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    const/4 v5, 0x3

    aget-byte v0, v0, v5

    const-wide/16 v7, 0xec

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    aget-byte v7, v7, v11

    if-ne v0, v7, :cond_c

    aget-byte v0, v4, v5

    const-wide/16 v4, 0x603

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    aget-byte v4, v4, v11

    if-eq v0, v4, :cond_a

    goto :goto_9

    .line 23
    :cond_a
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->scenario:I

    invoke-static {v13, v14, v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->decode([B[BI)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState$Snapshot;

    move-result-object v0

    if-nez v0, :cond_b

    const-string v4, "Waiting for gameplay"

    goto :goto_8

    :cond_b
    const-string v4, "Live"

    :goto_8
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->status:Ljava/lang/String;

    return-object v0

    .line 22
    :cond_c
    :goto_9
    const-string v0, "Entering area"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    .line 24
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryScenarioState;->status:Ljava/lang/String;

    return-object v3
.end method
