.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;
.super Ljava/lang/Object;
.source "DragonWarriorIIIState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;
    }
.end annotation


# static fields
.field public static final WRAM_SIZE:I = 0x1000


# instance fields
.field final cartridgeHeader:[B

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

.field public volatile status:Ljava/lang/String;

.field public volatile trackingResetSuggested:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, "Waiting for Dragon Warrior III"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    .line 20
    if-eqz p2, :cond_0

    array-length v0, p2

    const/16 v1, 0x50

    if-ne v0, v1, :cond_0

    .line 21
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->client:Ljava/lang/Object;

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->cartridgeHeader:[B

    .line 22
    const-string p2, "kotlin.Pair"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->pair:Ljava/lang/reflect/Constructor;

    .line 23
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Ljava/util/List;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {p2, v0}, [Ljava/lang/Class;

    move-result-object p2

    const-string v0, "readBatch"

    invoke-virtual {p1, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->read:Ljava/lang/reflect/Method;

    .line 24
    return-void

    .line 20
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Cartridge header"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static bankAddress(I)J
    .locals 4

    .line 36
    if-ltz p0, :cond_1

    const/4 v0, 0x7

    if-gt p0, v0, :cond_1

    .line 37
    const-wide/16 v0, 0x1000

    const/4 v2, 0x2

    if-ge p0, v2, :cond_0

    int-to-long v2, p0

    mul-long/2addr v2, v0

    const-wide/32 v0, 0xc000

    goto :goto_0

    :cond_0
    sub-int/2addr p0, v2

    int-to-long v2, p0

    mul-long/2addr v2, v0

    const-wide/32 v0, 0x10000

    :goto_0
    add-long/2addr v2, v0

    return-wide v2

    .line 36
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "WRAM bank"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static chunk(JI)I
    .locals 2

    .line 25
    const-wide/16 v0, 0xfff

    and-long/2addr p0, v0

    long-to-int p0, p0

    rsub-int p0, p0, 0x1000

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 p1, 0x200

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method static collect(Ljava/util/Map;JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 30
    new-array v0, p3, [B

    .line 31
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    int-to-long v3, v2

    add-long/2addr v3, p1

    sub-int v5, p3, v2

    invoke-static {v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->chunk(JI)I

    move-result v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 32
    if-eqz v3, :cond_1

    array-length v4, v3

    if-eq v4, v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v3, v1, v0, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v5

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 33
    :cond_2
    return-object v0
.end method

.method public static decode([[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;
    .locals 44

    .line 116
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    const/4 v0, 0x0

    if-eqz v15, :cond_21

    array-length v1, v15

    const/16 v2, 0x8

    if-ne v1, v2, :cond_21

    if-eqz v14, :cond_21

    array-length v1, v14

    const/16 v3, 0x100

    if-ne v1, v3, :cond_21

    if-eqz v13, :cond_21

    array-length v1, v13

    const/16 v4, 0xa0

    if-ne v1, v4, :cond_21

    if-eqz v12, :cond_21

    array-length v1, v12

    const/16 v5, 0x2000

    if-eq v1, v5, :cond_0

    goto/16 :goto_19

    .line 117
    :cond_0
    array-length v1, v15

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/16 v8, 0x1000

    if-ge v7, v1, :cond_3

    aget-object v9, v15, v7

    if-eqz v9, :cond_2

    array-length v9, v9

    if-eq v9, v8, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0

    .line 118
    :cond_3
    if-nez p4, :cond_4

    new-array v1, v6, [B

    move-object v11, v1

    goto :goto_2

    :cond_4
    move-object/from16 v11, p4

    :goto_2
    array-length v1, v11

    if-eqz v1, :cond_5

    array-length v1, v11

    if-eq v1, v5, :cond_5

    return-object v0

    .line 119
    :cond_5
    aget-object v0, v15, v6

    const/16 v1, 0x295

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    const/16 v5, 0xc78

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v5

    const/16 v7, 0xc7a

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v7

    .line 120
    const/16 v9, 0xcc0

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v9

    const/16 v10, 0xcc1

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->word([BI)I

    move-result v10

    const/16 v2, 0xcd3

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v2

    const/16 v17, 0x10

    mul-int/lit8 v2, v2, 0x10

    const/16 v4, 0xcd4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    .line 123
    const/4 v6, 0x7

    const/4 v3, 0x3

    if-ne v1, v6, :cond_6

    const/16 v6, 0xcd2

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v6

    if-gt v6, v3, :cond_6

    const/16 v6, 0x299

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v23

    if-nez v23, :cond_6

    const/16 v6, 0x40

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    .line 126
    :goto_3
    if-eqz v3, :cond_7

    const/16 v6, 0x96

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v6

    goto :goto_4

    :cond_7
    const/16 v6, 0xb8

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->word([BI)I

    move-result v6

    :goto_4
    move/from16 v24, v6

    if-eqz v3, :cond_8

    const/16 v6, 0x9a

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v6

    goto :goto_5

    :cond_8
    const/16 v6, 0xba

    invoke-static {v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->word([BI)I

    move-result v6

    :goto_5
    move/from16 v25, v6

    .line 127
    const/16 v6, 0x7f

    if-ne v5, v6, :cond_9

    const/4 v6, 0x1

    goto :goto_6

    :cond_9
    const/4 v6, 0x0

    .line 128
    :goto_6
    const/16 v8, 0x4000

    if-lt v10, v8, :cond_b

    const v8, 0x8000

    if-ge v10, v8, :cond_b

    if-lez v2, :cond_b

    if-lez v4, :cond_b

    const/16 v8, 0x100

    if-gt v2, v8, :cond_b

    if-gt v4, v8, :cond_b

    if-nez v6, :cond_a

    mul-int v8, v2, v4

    move/from16 v21, v2

    const/16 v2, 0x1000

    if-gt v8, v2, :cond_c

    goto :goto_7

    :cond_a
    move/from16 v21, v2

    :goto_7
    const/4 v2, 0x1

    goto :goto_8

    :cond_b
    move/from16 v21, v2

    :cond_c
    const/4 v2, 0x0

    .line 131
    :goto_8
    const/4 v8, 0x2

    if-ne v1, v8, :cond_d

    if-eqz v2, :cond_d

    const/16 v2, 0x40

    invoke-static {v14, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v8

    and-int/lit16 v2, v8, 0x80

    if-eqz v2, :cond_d

    const/16 v2, 0x299

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v2

    if-nez v2, :cond_d

    const/16 v27, 0x1

    goto :goto_9

    :cond_d
    const/16 v27, 0x0

    .line 132
    :goto_9
    const/4 v2, 0x1

    if-ne v1, v2, :cond_e

    const/16 v28, 0x1

    goto :goto_a

    :cond_e
    const/16 v28, 0x0

    :goto_a
    if-eqz v1, :cond_10

    const/4 v2, 0x3

    if-eq v1, v2, :cond_10

    const/16 v2, 0x9

    if-ne v1, v2, :cond_f

    goto :goto_b

    :cond_f
    const/16 v23, 0x0

    goto :goto_c

    :cond_10
    :goto_b
    const/16 v23, 0x1

    .line 133
    :goto_c
    add-int/lit8 v2, v24, 0x58

    const/16 v8, 0xca7

    aget-byte v8, v0, v8

    add-int/2addr v2, v8

    const v8, 0xffff

    and-int/2addr v2, v8

    add-int/lit8 v29, v25, 0x50

    const/16 v30, 0xca6

    aget-byte v0, v0, v30

    add-int v29, v29, v0

    and-int v0, v29, v8

    .line 135
    if-eqz v3, :cond_11

    invoke-static/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->scenePlayerKnown([B[B)Z

    move-result v8

    if-eqz v8, :cond_11

    const/4 v8, 0x1

    goto :goto_d

    :cond_11
    const/4 v8, 0x0

    .line 136
    :goto_d
    if-eqz v3, :cond_14

    if-eqz v8, :cond_12

    const/4 v0, 0x1

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v2

    add-int v2, v24, v2

    goto :goto_e

    :cond_12
    const/4 v0, 0x1

    const/4 v2, 0x0

    :goto_e
    if-eqz v8, :cond_13

    const/4 v0, 0x0

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v19

    add-int v19, v25, v19

    goto :goto_f

    :cond_13
    const/4 v0, 0x0

    move/from16 v19, v0

    :goto_f
    move v0, v2

    move/from16 v2, v19

    const/16 v26, 0x1

    goto :goto_10

    :cond_14
    move/from16 v19, v0

    const/4 v0, 0x0

    const/16 v26, 0x1

    move v0, v2

    move/from16 v2, v19

    .line 137
    :goto_10
    if-eqz v6, :cond_15

    and-int/lit16 v0, v0, 0xfff

    and-int/lit16 v2, v2, 0xfff

    :cond_15
    move/from16 v29, v0

    move/from16 v30, v2

    .line 138
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 139
    const/16 v0, 0x40

    invoke-static {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v31

    and-int/lit8 v0, v31, 0x4

    if-eqz v0, :cond_16

    move/from16 v0, v17

    goto :goto_11

    :cond_16
    const/16 v0, 0x8

    .line 140
    :goto_11
    if-nez v27, :cond_18

    if-eqz v3, :cond_17

    goto :goto_12

    :cond_17
    move/from16 p4, v4

    move-object/from16 v22, v11

    goto/16 :goto_16

    :cond_18
    :goto_12
    const/16 v3, 0x40

    invoke-static {v14, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    const/16 v20, 0x2

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_1e

    .line 141
    const/4 v3, 0x0

    :goto_13
    move/from16 p4, v4

    const/16 v4, 0x28

    if-ge v3, v4, :cond_1d

    .line 142
    mul-int/lit8 v4, v3, 0x4

    move-object/from16 v22, v11

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v11

    add-int/lit8 v12, v4, 0x1

    invoke-static {v13, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v12

    .line 143
    if-eqz v11, :cond_1c

    const/16 v14, 0xa0

    if-ge v11, v14, :cond_1c

    if-eqz v12, :cond_1c

    const/16 v14, 0xa8

    if-lt v12, v14, :cond_19

    const/4 v4, 0x2

    const/16 v15, 0x8

    goto :goto_15

    .line 144
    :cond_19
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;

    add-int/lit8 v15, v4, 0x2

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v35

    add-int/lit8 v4, v4, 0x3

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v36

    add-int/lit8 v38, v12, -0x8

    add-int/lit8 v39, v11, -0x10

    add-int v4, v24, v12

    const/16 v15, 0x8

    add-int/lit8 v40, v4, -0x8

    add-int v4, v25, v11

    add-int/lit8 v41, v4, -0x10

    if-eqz v8, :cond_1a

    const/4 v4, 0x2

    if-ge v3, v4, :cond_1b

    move/from16 v43, v26

    goto :goto_14

    :cond_1a
    const/4 v4, 0x2

    :cond_1b
    const/16 v43, 0x0

    :goto_14
    const/16 v42, 0x0

    move-object/from16 v31, v14

    move/from16 v32, v3

    move/from16 v33, v11

    move/from16 v34, v12

    move/from16 v37, v0

    invoke-direct/range {v31 .. v43}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Actor;-><init>(IIIIIIIIIIZZ)V

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 143
    :cond_1c
    const/4 v4, 0x2

    const/16 v15, 0x8

    .line 141
    :goto_15
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v12, p3

    move/from16 v4, p4

    move-object/from16 v11, v22

    goto :goto_13

    :cond_1d
    move-object/from16 v22, v11

    goto :goto_16

    .line 140
    :cond_1e
    move/from16 p4, v4

    move-object/from16 v22, v11

    .line 147
    :goto_16
    new-instance v31, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    if-nez v27, :cond_1f

    if-nez v28, :cond_1f

    if-nez v23, :cond_1f

    move/from16 v15, v26

    goto :goto_17

    :cond_1f
    const/4 v15, 0x0

    :goto_17
    if-eqz v6, :cond_20

    if-eqz v27, :cond_20

    move/from16 v16, v26

    goto :goto_18

    :cond_20
    const/16 v16, 0x0

    :goto_18
    move-object/from16 v0, v31

    move-object/from16 v26, v2

    move/from16 v6, v21

    move v2, v5

    move v3, v7

    move/from16 v7, p4

    move v4, v9

    move v5, v10

    move/from16 v8, v24

    move/from16 v9, v25

    move/from16 v10, v29

    move-object/from16 v21, v22

    move/from16 v11, v30

    move/from16 v12, v27

    move/from16 v13, v28

    move/from16 v14, v23

    move-object/from16 v17, p0

    move-object/from16 v18, p1

    move-object/from16 v19, p2

    move-object/from16 v20, p3

    move-object/from16 v22, v26

    invoke-direct/range {v0 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;-><init>(IIIIIIIIIIIZZZZZ[[B[B[B[B[BLjava/util/List;)V

    return-object v31

    .line 116
    :cond_21
    :goto_19
    return-object v0
.end method

.method static scenePlayerKnown([B[B)Z
    .locals 5

    .line 111
    const/16 v0, 0x40

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result p0

    const/4 v1, 0x4

    and-int/2addr p0, v1

    const/4 v2, 0x0

    if-eqz p0, :cond_0

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result p0

    if-lez p0, :cond_0

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result p0

    const/16 v3, 0xa0

    if-ge p0, v3, :cond_0

    const/4 p0, 0x1

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    if-lez v3, :cond_0

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    const/16 v4, 0xa8

    if-ge v3, v4, :cond_0

    .line 112
    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    if-ne v1, v3, :cond_0

    const/4 v1, 0x5

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v1

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    add-int/lit8 v3, v3, 0x8

    if-ne v1, v3, :cond_0

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v3

    if-ge v3, v0, :cond_0

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v0

    const/4 v3, 0x3

    and-int/2addr v0, v3

    if-nez v0, :cond_0

    .line 113
    const/4 v0, 0x6

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v0

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v4

    add-int/2addr v4, v1

    if-ne v0, v4, :cond_0

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x7

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result p1

    if-nez p1, :cond_0

    move v2, p0

    goto :goto_0

    :cond_0
    nop

    .line 111
    :goto_0
    return v2
.end method

.method public static u([BI)I
    .locals 0

    .line 106
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static word([BI)I
    .locals 1

    .line 107
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;
    .locals 23

    .line 40
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->trackingResetSuggested:Z

    .line 42
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v5, 0x100

    const/16 v7, 0x50

    invoke-virtual {v1, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    .line 43
    move v8, v0

    :goto_0
    const/16 v9, 0x1000

    const/4 v10, 0x5

    const/4 v11, 0x4

    const/16 v12, 0x8

    if-ge v8, v12, :cond_1

    if-eq v8, v11, :cond_0

    if-eq v8, v10, :cond_0

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->bankAddress(I)J

    move-result-wide v10

    invoke-virtual {v1, v4, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 47
    :cond_1
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v13, 0x11fff

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 v0, 0x2001

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v15, v13}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    const-wide/32 v13, 0xff00

    const/16 v8, 0x80

    invoke-virtual {v1, v4, v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0xff80

    invoke-virtual {v1, v4, v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const/16 v15, 0xa0

    const-wide/32 v13, 0xfe00

    invoke-virtual {v1, v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0x8000

    const/16 v15, 0x2000

    invoke-virtual {v1, v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    .line 51
    const-wide/32 v13, 0xc180

    const/4 v15, 0x1

    invoke-virtual {v1, v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0xc2ab

    invoke-virtual {v1, v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0xc2ad

    const/4 v15, 0x2

    invoke-virtual {v1, v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v13, 0xcd7b

    const/4 v15, 0x3

    invoke-virtual {v1, v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    .line 52
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->read:Ljava/lang/reflect/Method;

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->client:Ljava/lang/Object;

    const-wide/16 v21, 0x15e

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    filled-new-array {v4, v15}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v13, v14, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    .line 53
    invoke-static {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    .line 54
    if-nez v5, :cond_2

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    return-object v3

    .line 55
    :cond_2
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->cartridgeHeader:[B

    invoke-static {v6, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    return-object v3

    .line 56
    :cond_3
    new-array v5, v12, [[B

    .line 57
    const/4 v6, 0x0

    :goto_1
    if-ge v6, v12, :cond_5

    if-eq v6, v11, :cond_4

    if-eq v6, v10, :cond_4

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->bankAddress(I)J

    move-result-wide v13

    invoke-static {v4, v13, v14, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v13

    aput-object v13, v5, v6

    aget-object v13, v5, v6

    if-nez v13, :cond_4

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    return-object v3

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 58
    :cond_5
    const-wide/32 v13, 0x11fff

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const-wide/32 v13, 0xff00

    invoke-static {v4, v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    const-wide/32 v13, 0xff80

    invoke-static {v4, v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v13

    .line 59
    if-eqz v6, :cond_1f

    array-length v14, v6

    if-ne v14, v0, :cond_1f

    if-eqz v9, :cond_1f

    if-nez v13, :cond_6

    goto/16 :goto_d

    .line 60
    :cond_6
    const/16 v14, 0x1001

    const/4 v15, 0x1

    invoke-static {v6, v15, v14}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v14

    aput-object v14, v5, v11

    const/16 v14, 0x1001

    invoke-static {v6, v14, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    aput-object v0, v5, v10

    .line 61
    const/16 v0, 0x100

    invoke-static {v9, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const/4 v6, 0x0

    invoke-static {v13, v6, v0, v8, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 62
    const/16 v6, 0xa0

    const-wide/32 v8, 0xfe00

    invoke-static {v4, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v8, 0x8000

    const/16 v10, 0x2000

    invoke-static {v4, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v8

    .line 63
    if-eqz v0, :cond_1e

    if-eqz v6, :cond_1e

    if-nez v8, :cond_7

    goto/16 :goto_c

    .line 64
    :cond_7
    const-wide/32 v9, 0xc180

    const/4 v13, 0x1

    invoke-static {v4, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    const-wide/32 v14, 0xc2ab

    invoke-static {v4, v14, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v10

    const-wide/32 v13, 0xc2ad

    const/4 v15, 0x2

    invoke-static {v4, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v13

    const-wide/32 v14, 0xcd7b

    const/4 v7, 0x3

    invoke-static {v4, v14, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 65
    if-eqz v9, :cond_1d

    if-eqz v10, :cond_1d

    if-eqz v13, :cond_1d

    if-nez v4, :cond_8

    goto/16 :goto_b

    .line 66
    :cond_8
    const/4 v7, 0x0

    aget-byte v9, v9, v7

    aget-object v14, v5, v7

    const/16 v15, 0x180

    aget-byte v14, v14, v15
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v15, "Entering area"

    if-ne v9, v14, :cond_1c

    :try_start_1
    aget-byte v9, v10, v7

    aget-object v10, v5, v7

    const/16 v14, 0x2ab

    aget-byte v10, v10, v14

    if-ne v9, v10, :cond_1c

    aget-object v9, v5, v7

    .line 67
    const/16 v7, 0x2ad

    const/16 v10, 0x2af

    invoke-static {v9, v7, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v13, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_1c

    const/4 v7, 0x0

    aget-object v9, v5, v7

    .line 68
    const/16 v7, 0xd7b

    const/16 v10, 0xd7e

    invoke-static {v9, v7, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v4, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_9

    goto/16 :goto_a

    .line 72
    :cond_9
    const/4 v4, 0x0

    aget-object v7, v5, v4

    const/16 v4, 0x295

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->u([BI)I

    move-result v7

    const/4 v9, 0x7

    const/4 v10, 0x6

    const-wide/32 v13, 0xc295

    if-ne v7, v9, :cond_11

    .line 73
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v7, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v11, 0xccd2

    const/4 v9, 0x1

    invoke-virtual {v1, v7, v11, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v11, 0xcdbc

    invoke-virtual {v1, v7, v11, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    .line 74
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->read:Ljava/lang/reflect/Method;

    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->client:Ljava/lang/Object;

    const-wide/16 v17, 0x64

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    filled-new-array {v7, v12}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v9, v11, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    .line 75
    invoke-static {v7, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    const-wide/32 v10, 0xccd2

    const/4 v12, 0x1

    invoke-static {v7, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v10

    const-wide/32 v13, 0xcdbc

    invoke-static {v7, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 76
    if-eqz v9, :cond_10

    if-eqz v10, :cond_10

    if-nez v7, :cond_a

    goto :goto_4

    .line 77
    :cond_a
    const/4 v11, 0x0

    aget-byte v12, v9, v11

    aget-object v13, v5, v11

    aget-byte v4, v13, v4

    if-ne v12, v4, :cond_f

    const/4 v4, 0x4

    aget-byte v4, v9, v4

    aget-object v9, v5, v11

    const/16 v12, 0x299

    aget-byte v9, v9, v12

    if-eq v4, v9, :cond_b

    goto :goto_3

    .line 80
    :cond_b
    aget-byte v4, v10, v11

    aget-object v9, v5, v11

    const/16 v10, 0xcd2

    aget-byte v9, v9, v10

    if-ne v4, v9, :cond_e

    aget-byte v4, v7, v11

    aget-object v7, v5, v11

    const/16 v9, 0xdbc

    aget-byte v7, v7, v9

    if-eq v4, v7, :cond_c

    goto :goto_2

    .line 81
    :cond_c
    new-array v4, v11, [B

    invoke-static {v5, v0, v6, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->decode([[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    move-result-object v0

    .line 82
    if-eqz v0, :cond_d

    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->scene:Z

    if-eqz v4, :cond_d

    const-string v15, "Live"

    :cond_d
    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    .line 83
    return-object v0

    .line 80
    :cond_e
    :goto_2
    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    return-object v3

    .line 78
    :cond_f
    :goto_3
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->trackingResetSuggested:Z

    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    return-object v3

    .line 76
    :cond_10
    :goto_4
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    return-object v3

    .line 86
    :cond_11
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v7, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0xcc78

    invoke-virtual {v1, v7, v3, v4, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0xccc0

    const/4 v9, 0x3

    invoke-virtual {v1, v7, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0xccd3

    const/16 v9, 0x1c

    invoke-virtual {v1, v7, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    const-wide/32 v3, 0xcbbb

    const/16 v9, 0x50

    invoke-virtual {v1, v7, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->request(Ljava/util/List;JI)V

    .line 87
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->read:Ljava/lang/reflect/Method;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->client:Ljava/lang/Object;

    const-wide/16 v19, 0x64

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 88
    invoke-static {v3, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    const-wide/32 v9, 0xcc78

    invoke-static {v3, v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v7

    const-wide/32 v9, 0xccc0

    const/4 v12, 0x3

    invoke-static {v3, v9, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    const-wide/32 v12, 0xccd3

    const/16 v10, 0x1c

    invoke-static {v3, v12, v13, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v10

    const-wide/32 v12, 0xcbbb

    const/16 v14, 0x50

    invoke-static {v3, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->collect(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 89
    if-eqz v4, :cond_1b

    if-eqz v7, :cond_1b

    if-eqz v9, :cond_1b

    if-eqz v10, :cond_1b

    if-nez v3, :cond_12

    goto/16 :goto_9

    .line 90
    :cond_12
    const/4 v12, 0x0

    aget-byte v13, v4, v12

    aget-object v14, v5, v12

    const/16 v16, 0x295

    aget-byte v14, v14, v16

    if-ne v13, v14, :cond_1a

    const/4 v13, 0x4

    aget-byte v4, v4, v13

    aget-object v13, v5, v12

    const/16 v14, 0x299

    aget-byte v13, v13, v14

    if-ne v4, v13, :cond_1a

    aget-byte v4, v7, v12

    aget-object v13, v5, v12

    const/16 v12, 0xc78

    aget-byte v12, v13, v12

    if-ne v4, v12, :cond_1a

    const/4 v4, 0x2

    aget-byte v4, v7, v4

    const/4 v7, 0x0

    aget-object v12, v5, v7

    const/16 v13, 0xc7a

    aget-byte v12, v12, v13

    if-ne v4, v12, :cond_1a

    aget-object v4, v5, v7

    .line 92
    const/16 v7, 0xcc0

    const/16 v12, 0xcc3

    invoke-static {v4, v7, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v9, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_1a

    .line 93
    const/16 v4, 0x17

    invoke-static {v10, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    const/4 v7, 0x0

    aget-object v9, v5, v7

    const/16 v7, 0xcd3

    const/16 v12, 0xcea

    invoke-static {v9, v7, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    invoke-static {v4, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_13

    goto :goto_8

    .line 99
    :cond_13
    const/4 v4, 0x0

    aget-object v7, v5, v4

    const/16 v4, 0xcd3

    const/16 v9, 0xcef

    invoke-static {v7, v4, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v10, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_19

    const/4 v4, 0x0

    aget-object v7, v5, v4

    .line 100
    const/16 v4, 0xbbb

    const/16 v9, 0xc0b

    invoke-static {v7, v4, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_14

    goto :goto_7

    .line 101
    :cond_14
    const/4 v3, 0x0

    new-array v3, v3, [B

    invoke-static {v5, v0, v6, v8, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->decode([[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;

    move-result-object v0

    .line 102
    if-nez v0, :cond_16

    :cond_15
    :goto_5
    goto :goto_6

    :cond_16
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->field:Z

    if-eqz v3, :cond_17

    const-string v15, "Live"

    goto :goto_5

    :cond_17
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->battle:Z

    if-eqz v3, :cond_18

    const-string v15, "Battle"

    goto :goto_5

    :cond_18
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState$Snapshot;->title:Z

    if-eqz v3, :cond_15

    const-string v15, "Waiting for gameplay"

    goto :goto_5

    :goto_6
    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    .line 103
    return-object v0

    .line 100
    :cond_19
    :goto_7
    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 94
    :cond_1a
    :goto_8
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->trackingResetSuggested:Z

    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 89
    :cond_1b
    :goto_9
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 68
    :cond_1c
    :goto_a
    iput-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 65
    :cond_1d
    :goto_b
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 63
    :cond_1e
    :goto_c
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 59
    :cond_1f
    :goto_d
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 104
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2
.end method

.method request(Ljava/util/List;JI)V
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

    .line 27
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    int-to-long v1, v0

    add-long/2addr v1, p2

    sub-int v3, p4, v0

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->chunk(JI)I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIIState;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v0, v3

    goto :goto_0

    .line 28
    :cond_0
    return-void
.end method
