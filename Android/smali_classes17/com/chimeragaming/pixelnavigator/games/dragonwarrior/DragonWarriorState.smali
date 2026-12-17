.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;
.super Ljava/lang/Object;
.source "DragonWarriorState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;
    }
.end annotation


# static fields
.field public static final RAM_SIZE:I = 0xa00

.field public static final RAM_START:I = 0xc700


# instance fields
.field final client:Ljava/lang/Object;

.field final header:[B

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


# direct methods
.method public constructor <init>(Ljava/lang/Object;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const-string v0, "Waiting for Dragon Warrior I & II"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    .line 15
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->client:Ljava/lang/Object;

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->header:[B

    .line 16
    const-string p2, "kotlin.Pair"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-class v0, Ljava/lang/Object;

    const-class v1, Ljava/lang/Object;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->pair:Ljava/lang/reflect/Constructor;

    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Ljava/util/List;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {p2, v0}, [Ljava/lang/Class;

    move-result-object p2

    const-string v0, "readBatch"

    invoke-virtual {p1, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->read:Ljava/lang/reflect/Method;

    .line 18
    return-void
.end method

.method static animation([BII)I
    .locals 3

    .line 90
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xa0

    if-ge v0, v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v1, v0, 0x2

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0xfb

    if-ne v2, p1, :cond_0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result p0

    shr-int/lit8 p0, p0, 0x2

    and-int/lit8 p0, p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    .line 91
    :cond_1
    return p2
.end method

.method static chunk(JI)I
    .locals 2

    .line 22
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
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;JI)[B"
        }
    .end annotation

    .line 24
    new-array v0, p3, [B

    .line 25
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_2

    int-to-long v3, v2

    add-long/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {p0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    sub-int v6, p3, v2

    invoke-static {v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->chunk(JI)I

    move-result v3

    .line 26
    if-eqz v5, :cond_1

    array-length v4, v5

    if-eq v4, v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v5, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v3

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0

    .line 27
    :cond_2
    return-object v0
.end method

.method public static decode([B[B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;
    .locals 32

    .line 58
    move-object/from16 v15, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v11, p3

    array-length v2, v15

    const/16 v3, 0xa00

    const/4 v4, 0x0

    if-ne v2, v3, :cond_13

    array-length v2, v0

    const/16 v3, 0x40

    if-ne v2, v3, :cond_13

    array-length v2, v1

    const/16 v3, 0x50

    if-ne v2, v3, :cond_13

    array-length v2, v11

    const/16 v3, 0xa0

    if-ne v2, v3, :cond_13

    move-object/from16 v10, p4

    array-length v2, v10

    const/16 v5, 0x800

    if-eq v2, v5, :cond_0

    goto/16 :goto_d

    .line 59
    :cond_0
    const/16 v2, 0x1ea

    invoke-static {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v2

    const/4 v5, 0x1

    if-le v2, v5, :cond_1

    return-object v4

    .line 60
    :cond_1
    const/16 v4, 0x172

    invoke-static {v15, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v4

    const/4 v7, 0x3

    if-nez v4, :cond_2

    const/16 v8, 0x1a8

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_2

    const/16 v8, 0x1a9

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v8

    if-ne v8, v7, :cond_2

    const/16 v8, 0x1b0

    invoke-static {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v8

    and-int/lit8 v8, v8, 0x7f

    goto :goto_0

    :cond_2
    const/4 v8, -0x1

    .line 61
    :goto_0
    if-le v8, v5, :cond_3

    const/4 v8, -0x1

    .line 62
    :cond_3
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 63
    if-ne v4, v5, :cond_4

    move/from16 v16, v5

    goto :goto_1

    :cond_4
    const/16 v16, 0x0

    .line 64
    :goto_1
    const/16 v13, 0x12

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v17

    const/16 v13, 0x15

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v18

    const/16 v13, 0x33

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v19

    const/16 v13, 0x37

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v20

    .line 65
    const/16 v0, 0x191

    if-eqz v16, :cond_11

    .line 66
    const/4 v13, 0x0

    :goto_2
    const/16 v6, 0x20

    if-ge v13, v6, :cond_9

    .line 67
    mul-int/lit8 v6, v13, 0x20

    add-int/lit16 v6, v6, 0x577

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v12

    const/16 v3, 0xff

    if-ne v12, v3, :cond_5

    goto/16 :goto_4

    .line 68
    :cond_5
    and-int/lit8 v3, v12, 0x20

    if-eqz v3, :cond_6

    and-int/lit8 v3, v12, 0x11

    if-nez v3, :cond_8

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;

    add-int/lit8 v12, v6, 0x1

    invoke-static {v15, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v12

    add-int/lit8 v5, v6, 0x2

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v5

    add-int/lit8 v6, v6, 0x3

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    invoke-direct {v3, v13, v12, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Terrain;-><init>(IIII)V

    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 69
    :cond_6
    and-int/lit16 v3, v12, 0x80

    if-eqz v3, :cond_7

    goto :goto_3

    .line 70
    :cond_7
    add-int/lit8 v3, v6, 0x18

    invoke-static {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v25

    add-int/lit8 v3, v6, 0x1a

    invoke-static {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->word([BI)I

    move-result v26

    .line 71
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;

    add-int/lit8 v5, v6, 0x1

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v23

    add-int/lit8 v5, v6, 0x6

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v5

    and-int/lit8 v24, v5, 0x3

    add-int/lit8 v5, v6, 0x16

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v27

    add-int/lit8 v6, v6, 0x17

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v28

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v5

    invoke-static {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    shr-int/lit8 v6, v6, 0x4

    const/4 v12, 0x1

    and-int/2addr v6, v12

    invoke-static {v11, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->animation([BII)I

    move-result v29

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v21, v3

    move/from16 v22, v13

    invoke-direct/range {v21 .. v31}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;-><init>(IIIIIIIIZZ)V

    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    :cond_8
    :goto_3
    add-int/lit8 v13, v13, 0x1

    const/16 v3, 0xa0

    const/4 v5, 0x1

    goto/16 :goto_2

    .line 73
    :cond_9
    :goto_4
    const/16 v3, 0x3f7

    invoke-static {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 74
    const/4 v5, 0x0

    :goto_5
    if-ge v5, v3, :cond_11

    .line 75
    mul-int/lit8 v6, v5, 0x3

    add-int/lit16 v6, v6, 0x3fb

    add-int/lit8 v12, v6, 0x2

    invoke-static {v15, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v12

    mul-int/lit8 v12, v12, 0x8

    .line 76
    const/4 v13, 0x0

    :goto_6
    const/16 v0, 0xa0

    if-ge v13, v0, :cond_d

    .line 77
    add-int/lit8 v0, v13, 0x2

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v7

    and-int/lit16 v7, v7, 0xf8

    if-ne v7, v12, :cond_c

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v7

    if-eqz v7, :cond_c

    add-int/lit8 v7, v13, 0x1

    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v21

    if-nez v21, :cond_a

    goto :goto_7

    .line 78
    :cond_a
    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v0

    const/16 v21, 0x3

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_b

    goto :goto_7

    .line 79
    :cond_b
    invoke-static {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v0

    add-int v0, v19, v0

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v7

    add-int v7, v20, v7

    add-int/lit8 v7, v7, -0x8

    add-int/lit8 v13, v13, 0x3

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v13

    and-int/lit8 v13, v13, 0x7

    move/from16 v28, v13

    const/4 v13, 0x1

    goto :goto_8

    .line 76
    :cond_c
    :goto_7
    add-int/lit8 v13, v13, 0x4

    const/16 v0, 0x191

    const/4 v7, 0x3

    goto :goto_6

    :cond_d
    move/from16 v0, v17

    move/from16 v7, v18

    const/4 v13, 0x0

    const/16 v28, -0x1

    .line 81
    :goto_8
    if-lez v5, :cond_e

    if-nez v13, :cond_e

    const/4 v7, 0x3

    goto :goto_b

    .line 82
    :cond_e
    if-nez v5, :cond_f

    move/from16 v25, v17

    move/from16 v26, v18

    goto :goto_9

    :cond_f
    move/from16 v25, v0

    move/from16 v26, v7

    .line 83
    :goto_9
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;

    add-int/lit8 v22, v5, 0x20

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v23

    add-int/lit8 v6, v6, 0x1

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    const/4 v7, 0x3

    and-int/lit8 v24, v6, 0x3

    const/16 v6, 0x191

    invoke-static {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v13

    shr-int/lit8 v6, v13, 0x4

    const/4 v13, 0x1

    and-int/2addr v6, v13

    invoke-static {v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->animation([BII)I

    move-result v29

    if-nez v5, :cond_10

    const/16 v31, 0x1

    goto :goto_a

    :cond_10
    const/16 v31, 0x0

    :goto_a
    const/16 v30, 0x1

    move-object/from16 v21, v0

    move/from16 v27, v12

    invoke-direct/range {v21 .. v31}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Actor;-><init>(IIIIIIIIZZ)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    :goto_b
    add-int/lit8 v5, v5, 0x1

    const/16 v0, 0x191

    goto/16 :goto_5

    .line 86
    :cond_11
    new-instance v22, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    const/4 v0, 0x1

    add-int/2addr v2, v0

    if-le v4, v0, :cond_12

    const/4 v5, 0x1

    goto :goto_c

    :cond_12
    const/4 v5, 0x0

    :goto_c
    const/16 v0, 0x223

    invoke-static {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v6

    const/16 v0, 0x224

    invoke-static {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v7

    .line 87
    const/16 v0, 0x191

    invoke-static {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v0

    shr-int/lit8 v0, v0, 0x4

    const/4 v3, 0x1

    and-int/lit8 v12, v0, 0x1

    const/4 v0, 0x6

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v13

    const/16 v0, 0x46

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v0

    move-object/from16 v21, v14

    move v14, v0

    move-object/from16 v0, v22

    move v1, v2

    move v2, v4

    move v3, v8

    move/from16 v4, v16

    move/from16 v8, v17

    move-object/from16 v23, v9

    move/from16 v9, v18

    move/from16 v10, v19

    move/from16 v11, v20

    move-object/from16 v15, p0

    move-object/from16 v16, p3

    move-object/from16 v17, p4

    move-object/from16 v18, p5

    move-object/from16 v19, p6

    move-object/from16 v20, v23

    invoke-direct/range {v0 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;-><init>(IIIZZIIIIIIIII[B[B[B[B[BLjava/util/List;Ljava/util/List;)V

    .line 86
    return-object v22

    .line 58
    :cond_13
    :goto_d
    return-object v4
.end method

.method public static u([BI)I
    .locals 0

    .line 55
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static word([BI)I
    .locals 1

    .line 56
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public readNative()Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;
    .locals 21

    .line 31
    move-object/from16 v1, p0

    const-string v2, "Connection interrupted"

    const/4 v3, 0x0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v4, 0x100

    const/16 v6, 0x50

    invoke-virtual {v1, v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    .line 32
    const/16 v7, 0xa00

    const-wide/32 v8, 0xc700

    invoke-virtual {v1, v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    const/16 v10, 0x40

    const-wide/32 v11, 0xff80

    invoke-virtual {v1, v0, v11, v12, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    .line 33
    const-wide/32 v13, 0xd230

    invoke-virtual {v1, v0, v13, v14, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    const/16 v15, 0xa0

    const-wide/32 v13, 0xfe00

    invoke-virtual {v1, v0, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    .line 34
    const/16 v13, 0x800

    const-wide/32 v10, 0x8000

    invoke-virtual {v1, v0, v10, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0x90a0

    const/16 v12, 0x10

    invoke-virtual {v1, v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    const-wide/32 v10, 0x97f0

    invoke-virtual {v1, v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    .line 35
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->read:Ljava/lang/reflect/Method;

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->client:Ljava/lang/Object;

    const-wide/16 v19, 0xfa

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v0, v11}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v14, v10, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 36
    invoke-static {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    .line 37
    if-nez v4, :cond_0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    return-object v3

    .line 38
    :cond_0
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->header:[B

    invoke-static {v5, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v0, "Different game"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    return-object v3

    .line 39
    :cond_1
    invoke-static {v0, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v4

    const/16 v5, 0x40

    const-wide/32 v7, 0xff80

    invoke-static {v0, v7, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v5

    const-wide/32 v7, 0xd230

    invoke-static {v0, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v7

    .line 40
    const-wide/32 v8, 0xfe00

    invoke-static {v0, v8, v9, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v8

    const-wide/32 v9, 0x8000

    invoke-static {v0, v9, v10, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v9

    .line 41
    const-wide/32 v10, 0x90a0

    invoke-static {v0, v10, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v10

    const-wide/32 v13, 0x97f0

    invoke-static {v0, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v0

    .line 42
    if-eqz v4, :cond_b

    if-eqz v5, :cond_b

    if-eqz v7, :cond_b

    if-eqz v8, :cond_b

    if-eqz v9, :cond_b

    if-eqz v10, :cond_b

    if-nez v0, :cond_2

    goto/16 :goto_4

    .line 43
    :cond_2
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/16 v12, 0x52

    const-wide/32 v13, 0xc8d3

    invoke-virtual {v1, v11, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    const/4 v15, 0x7

    move-object/from16 v16, v7

    const-wide/32 v6, 0xc872

    invoke-virtual {v1, v11, v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->request(Ljava/util/List;JI)V

    .line 44
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->read:Ljava/lang/reflect/Method;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->client:Ljava/lang/Object;

    const-wide/16 v17, 0x64

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v11, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 45
    invoke-static {v3, v13, v14, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v6

    const-wide/32 v11, 0xc872

    invoke-static {v3, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->collect(Ljava/util/Map;JI)[B

    move-result-object v3

    .line 46
    if-eqz v6, :cond_a

    if-nez v3, :cond_3

    goto/16 :goto_3

    .line 47
    :cond_3
    const/16 v7, 0xe

    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    const/16 v11, 0x1d3

    const/16 v12, 0x1e1

    invoke-static {v4, v11, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v11

    invoke-static {v7, v11}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v11, "Entering area"

    if-eqz v7, :cond_9

    const/16 v7, 0x17

    :try_start_1
    aget-byte v7, v6, v7

    const/16 v12, 0x1ea

    aget-byte v12, v4, v12

    if-ne v7, v12, :cond_9

    const/16 v7, 0x50

    aget-byte v7, v6, v7

    const/16 v12, 0x223

    aget-byte v12, v4, v12

    if-ne v7, v12, :cond_9

    const/16 v7, 0x51

    aget-byte v6, v6, v7

    const/16 v7, 0x224

    aget-byte v7, v4, v7

    if-ne v6, v7, :cond_9

    const/4 v6, 0x0

    aget-byte v3, v3, v6

    const/16 v6, 0x172

    aget-byte v6, v4, v6

    if-eq v3, v6, :cond_4

    goto :goto_2

    .line 50
    :cond_4
    move-object/from16 v6, v16

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v0

    invoke-static/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->decode([B[B[B[B[B[B[B)Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;

    move-result-object v0

    .line 51
    if-nez v0, :cond_5

    :goto_0
    goto :goto_1

    :cond_5
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->selection:I

    if-ltz v3, :cond_6

    const-string v11, "Select a game"

    goto :goto_0

    :cond_6
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->field:Z

    if-eqz v3, :cond_7

    const-string v11, "Live"

    goto :goto_0

    :cond_7
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState$Snapshot;->battle:Z

    if-eqz v3, :cond_8

    const-string v11, "Battle"

    goto :goto_0

    :cond_8
    const-string v11, "Waiting for gameplay"

    goto :goto_0

    :goto_1
    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    .line 52
    return-object v0

    .line 48
    :cond_9
    :goto_2
    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 46
    :cond_a
    :goto_3
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

    const/4 v2, 0x0

    return-object v2

    .line 42
    :cond_b
    :goto_4
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x0

    return-object v2

    .line 53
    :catch_0
    move-exception v0

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->status:Ljava/lang/String;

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

    .line 20
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    int-to-long v1, v0

    add-long/2addr v1, p2

    sub-int v3, p4, v0

    invoke-static {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->chunk(JI)I

    move-result v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorState;->pair:Ljava/lang/reflect/Constructor;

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

    .line 21
    :cond_0
    return-void
.end method
