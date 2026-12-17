.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;
.super Ljava/lang/Object;
.source "Bof4BattleSupport.java"


# static fields
.field private static final BATTLE_MODE:J = 0x116fadL

.field private static final PACKAGE:Ljava/lang/String; = "com.chimeragaming.pixelnavigator.games.breathoffireiv."

.field private static final PARTY:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static arenaActive:Z

.field private static volatile confirmedExit:Z


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 9
    new-instance v0, Ljava/util/HashSet;

    const-string v6, "Ursula"

    const-string v7, "Fou-Lu"

    const-string v1, "Ryu"

    const-string v2, "Nina"

    const-string v3, "Cray"

    const-string v4, "Ershin"

    const-string v5, "Scias"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->PARTY:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ascii([BII)Ljava/lang/String;
    .locals 5

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    move v1, p1

    :goto_0
    add-int v2, p1, p2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_3

    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    const/16 v4, 0x20

    if-lt v2, v4, :cond_2

    const/16 v4, 0x7e

    if-le v2, v4, :cond_1

    goto :goto_1

    :cond_1
    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v3

    .line 85
    :cond_3
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_3

    :cond_4
    move-object v3, p0

    :goto_3
    return-object v3
.end method

.method public static batch(Ljava/lang/Object;[J[I)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[J[I)",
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

    .line 11
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 12
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 13
    const/4 v2, 0x0

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    aget-wide v3, p1, v2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aget v4, p2, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Ljava/util/List;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {p2, v0}, [Ljava/lang/Class;

    move-result-object p2

    const-string v0, "readBatch"

    invoke-virtual {p1, v0, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const-wide/16 v2, 0xfa

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {v1, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    return-object p0
.end method

.method public static decode([B[B[B[B)Ljava/lang/Object;
    .locals 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x0

    sput-boolean v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->confirmedExit:Z

    .line 51
    const/4 v4, 0x4

    move-object/from16 v5, p0

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_12

    const/16 v4, 0x3c

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_12

    const/16 v4, 0x938

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_12

    const/16 v4, 0x8b8

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->valid([BI)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_8

    .line 52
    :cond_0
    const-string v4, "com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVLiveEnemy"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-class v6, Ljava/lang/String;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v6 .. v16}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 53
    const-string v6, "com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVLivePartyMember"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8, v9, v10}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    .line 54
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 55
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 56
    move v10, v3

    :goto_0
    const/16 v13, 0x8

    const/4 v14, 0x6

    if-ge v10, v14, :cond_b

    .line 57
    mul-int/lit8 v15, v10, 0xa

    add-int/lit8 v3, v15, 0x2

    invoke-static {v0, v3, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->ascii([BII)Ljava/lang/String;

    move-result-object v3

    .line 58
    aget-byte v5, v0, v15

    const/16 v11, 0xff

    and-int/2addr v5, v11

    if-eq v5, v11, :cond_9

    if-eqz v3, :cond_9

    add-int/lit8 v15, v15, 0x1

    aget-byte v5, v0, v15

    if-lez v5, :cond_9

    aget-byte v5, v0, v15

    if-gt v5, v14, :cond_9

    invoke-interface {v9, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v29, v9

    goto/16 :goto_4

    .line 59
    :cond_1
    nop

    .line 60
    const/4 v5, -0x1

    const/4 v11, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v28, 0x0

    :goto_1
    if-ge v11, v14, :cond_7

    .line 61
    mul-int/lit16 v14, v11, 0x1c8

    .line 62
    invoke-static {v1, v14, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->ascii([BII)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v29, v9

    move/from16 v6, v28

    goto :goto_2

    .line 63
    :cond_2
    add-int/lit8 v12, v14, 0x14

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->word([BI)I

    move-result v12

    add-int/lit8 v13, v14, 0x38

    invoke-static {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->word([BI)I

    move-result v13

    move-object/from16 v29, v9

    add-int/lit8 v9, v14, 0x18

    invoke-static {v1, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->word([BI)I

    move-result v9

    move-object/from16 v30, v8

    add-int/lit8 v8, v14, 0x3c

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->word([BI)I

    move-result v8

    .line 64
    if-lez v13, :cond_6

    move/from16 v26, v14

    const v14, 0xf4240

    if-ge v13, v14, :cond_6

    if-lez v12, :cond_6

    if-gt v12, v13, :cond_6

    if-ltz v9, :cond_6

    if-ltz v8, :cond_6

    if-ge v8, v14, :cond_6

    if-le v9, v8, :cond_3

    move-object/from16 v31, v6

    move/from16 v6, v28

    goto :goto_2

    .line 65
    :cond_3
    aget-byte v14, v0, v15

    move-object/from16 v31, v6

    const/16 v6, 0xff

    and-int/2addr v14, v6

    move/from16 v6, v28

    if-lt v6, v14, :cond_4

    goto :goto_2

    .line 66
    :cond_4
    if-gez v5, :cond_5

    move/from16 v5, v26

    :cond_5
    add-int/lit8 v28, v6, 0x1

    add-int v19, v19, v12

    add-int v20, v20, v13

    add-int v21, v21, v9

    add-int v22, v22, v8

    goto :goto_3

    .line 64
    :cond_6
    move-object/from16 v31, v6

    move/from16 v6, v28

    .line 60
    :goto_2
    move/from16 v28, v6

    :goto_3
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v9, v29

    move-object/from16 v8, v30

    move-object/from16 v6, v31

    const/16 v13, 0x8

    const/4 v14, 0x6

    goto :goto_1

    .line 68
    :cond_7
    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v29, v9

    move/from16 v6, v28

    if-ltz v5, :cond_a

    if-nez v6, :cond_8

    goto :goto_4

    .line 69
    :cond_8
    aget-byte v8, v0, v15

    const/16 v9, 0xff

    and-int/2addr v8, v9

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 70
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    add-int/lit8 v6, v5, 0xa

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v6

    const/16 v8, 0x63

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    add-int/lit8 v12, v5, 0x42

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    add-int/lit8 v12, v5, 0x44

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    add-int/lit8 v12, v5, 0x46

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    add-int/lit8 v5, v5, 0x48

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    move-object/from16 v17, v3

    move-object/from16 v19, v6

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    move-object/from16 v22, v11

    filled-new-array/range {v17 .. v27}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 58
    :cond_9
    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v29, v9

    .line 56
    :cond_a
    :goto_4
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v9, v29

    move-object/from16 v8, v30

    move-object/from16 v6, v31

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 72
    :cond_b
    move-object/from16 v31, v6

    move-object/from16 v30, v8

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 73
    :cond_c
    const/4 v3, 0x0

    :goto_5
    const/4 v0, 0x6

    if-ge v3, v0, :cond_11

    .line 74
    mul-int/lit16 v1, v3, 0x1a4

    const/16 v4, 0x8

    invoke-static {v2, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->ascii([BII)Ljava/lang/String;

    move-result-object v5

    .line 75
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->PARTY:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    move-object/from16 v6, v30

    move-object/from16 v5, v31

    const/16 v9, 0x63

    const v10, 0xf4240

    goto :goto_7

    .line 76
    :cond_d
    add-int/lit8 v6, v1, 0xa

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v6

    add-int/lit8 v8, v1, 0x14

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->word([BI)I

    move-result v8

    add-int/lit8 v1, v1, 0x38

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->word([BI)I

    move-result v1

    .line 77
    const/4 v9, 0x1

    if-lt v6, v9, :cond_10

    const/16 v9, 0x63

    if-gt v6, v9, :cond_f

    if-lez v1, :cond_f

    const v10, 0xf4240

    if-ge v1, v10, :cond_e

    if-ltz v8, :cond_e

    if-gt v8, v1, :cond_e

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v5, v6, v8, v1}, [Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v5, v31

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v6, v30

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_e
    move-object/from16 v6, v30

    move-object/from16 v5, v31

    goto :goto_7

    :cond_f
    move-object/from16 v6, v30

    move-object/from16 v5, v31

    goto :goto_6

    :cond_10
    move-object/from16 v6, v30

    move-object/from16 v5, v31

    const/16 v9, 0x63

    :goto_6
    const v10, 0xf4240

    .line 73
    :goto_7
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v31, v5

    move-object/from16 v30, v6

    goto :goto_5

    .line 79
    :cond_11
    move-object/from16 v6, v30

    const-string v0, "com.chimeragaming.pixelnavigator.games.breathoffireiv.BreathOfFireIVLiveBattle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/util/List;

    const-class v2, Ljava/util/List;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    filled-new-array {v7, v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 51
    :cond_12
    :goto_8
    const/4 v0, 0x0

    return-object v0
.end method

.method public static exitedBattle()Z
    .locals 1

    .line 24
    sget-boolean v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->confirmedExit:Z

    return v0
.end method

.method private static half([BI)I
    .locals 1

    .line 87
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static read(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 26
    const/4 v0, 0x0

    sput-boolean v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->confirmedExit:Z

    .line 28
    const/4 v1, 0x0

    :try_start_0
    sget-boolean v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->arenaActive:Z

    .line 29
    const/4 v3, 0x4

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    .line 30
    const/4 v5, 0x7

    new-array v6, v5, [J

    fill-array-data v6, :array_0

    new-array v5, v5, [I

    fill-array-data v5, :array_1

    invoke-static {p0, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v5

    goto :goto_0

    .line 31
    :cond_0
    const/4 v5, 0x5

    new-array v5, v5, [J

    fill-array-data v5, :array_2

    const/16 v6, 0x8b8

    const/16 v7, 0x938

    const/16 v8, 0x3c

    filled-new-array {v3, v4, v8, v7, v6}, [I

    move-result-object v6

    invoke-static {p0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v5

    .line 32
    :goto_0
    const-wide/32 v6, 0x116fad

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 33
    nop

    .line 36
    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->valid([BI)Z

    move-result v7

    const-wide/32 v8, 0x11c944

    if-eqz v7, :cond_2

    .line 37
    aget-byte v7, v6, v0

    if-nez v7, :cond_1

    sput-boolean v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->confirmedExit:Z

    goto :goto_1

    .line 38
    :cond_1
    aget-byte v6, v6, v0

    if-ne v6, v4, :cond_2

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    const-wide/32 v10, 0x11dff8

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    const-wide/32 v10, 0x1c6f5c

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    const-wide/32 v11, 0x1c7a54

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    invoke-static {v6, v7, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->decode([B[B[B[B)Ljava/lang/Object;

    move-result-object v6

    goto :goto_2

    .line 40
    :cond_2
    :goto_1
    move-object v6, v1

    :goto_2
    if-eqz v6, :cond_4

    .line 41
    if-eqz v2, :cond_3

    move-object v2, v5

    goto :goto_3

    :cond_3
    const/4 v2, 0x2

    new-array v2, v2, [J

    fill-array-data v2, :array_3

    const/16 v7, 0x400

    const/16 v10, 0x1000

    filled-new-array {v10, v7}, [I

    move-result-object v7

    invoke-static {p0, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v2

    .line 42
    :goto_3
    const-wide/32 v10, 0x69800

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    const-wide/32 v10, 0x36400

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->updateArena([B[B)V

    sput-boolean v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->arenaActive:Z

    goto :goto_4

    .line 43
    :cond_4
    sget-boolean v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->confirmedExit:Z

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->clearArena()V

    sput-boolean v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->arenaActive:Z

    :cond_5
    :goto_4
    nop

    .line 44
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 45
    sget-boolean v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->confirmedExit:Z

    if-eqz v4, :cond_6

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v0

    const/16 v2, 0x805

    if-eq v0, v2, :cond_6

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->update(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    :cond_6
    return-object v6

    .line 47
    :catch_0
    move-exception p0

    return-object v1

    nop

    :array_0
    .array-data 8
        0x11c944
        0x116fad
        0x11dff8
        0x1c6f5c
        0x1c7a54
        0x69800
        0x36400
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x1
        0x3c
        0x938
        0x8b8
        0x1000
        0x400
    .end array-data

    :array_2
    .array-data 8
        0x11c944
        0x116fad
        0x11dff8
        0x1c6f5c
        0x1c7a54
    .end array-data

    :array_3
    .array-data 8
        0x69800
        0x36400
    .end array-data
.end method

.method private static valid([BI)Z
    .locals 0

    .line 81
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

.method private static word([BI)I
    .locals 1

    .line 88
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method public static world(Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 7

    .line 17
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    new-array v2, v1, [J

    const-wide/32 v3, 0x11c944

    const/4 v5, 0x0

    aput-wide v3, v2, v5

    const/4 v6, 0x4

    filled-new-array {v6}, [I

    move-result-object v6

    invoke-static {p0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object p0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 18
    if-nez p0, :cond_0

    :goto_0
    goto :goto_2

    :cond_0
    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->half([BI)I

    move-result p0

    const/16 v2, 0x805

    if-ne p0, v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v5

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :goto_2
    return-object v0

    .line 19
    :catch_0
    move-exception p0

    return-object v0
.end method
