.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;
.super Ljava/lang/Object;
.source "CotmEntities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static consumed(Ljava/util/Map;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 106
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 107
    const-wide/32 v1, 0x2020bd8

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 108
    if-eqz p0, :cond_1

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x8

    array-length v3, p0

    if-gt v2, v3, :cond_1

    .line 109
    add-int/lit8 v3, v1, 0x4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v3

    .line 110
    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_0

    const-wide/32 v5, 0x8000000

    cmp-long v1, v3, v5

    if-ltz v1, :cond_0

    const-wide/32 v5, 0x8800000

    cmp-long v1, v3, v5

    if-gez v1, :cond_0

    .line 111
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 108
    :cond_0
    move v1, v2

    goto :goto_0

    .line 113
    :cond_1
    return-object v0
.end method

.method public static event([BI)Z
    .locals 2

    .line 116
    div-int/lit8 v0, p1, 0x8

    add-int/lit8 v0, v0, 0xc

    .line 117
    if-ltz p1, :cond_0

    if-eqz p0, :cond_0

    const/16 v1, 0x80

    if-ge v0, v1, :cond_0

    aget-byte p0, p0, v0

    and-int/lit8 p1, p1, 0x7

    const/4 v0, 0x1

    shl-int p1, v0, p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static i32([BI)I
    .locals 1

    .line 120
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method public static parse(Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;",
            ">;"
        }
    .end annotation

    .line 54
    move-object/from16 v0, p0

    const-wide/32 v1, 0x2000000

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const-wide/32 v4, 0x2025368

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 55
    const-wide/32 v5, 0x2020bd8

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 56
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 57
    if-eqz v3, :cond_1a

    if-eqz v4, :cond_1a

    if-nez v7, :cond_0

    goto/16 :goto_d

    .line 58
    :cond_0
    const/16 v9, 0x814

    invoke-static {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v9

    const/16 v11, 0x80c

    invoke-static {v4, v11}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v11

    .line 59
    const-wide/32 v13, 0x2004460

    cmp-long v13, v9, v13

    if-nez v13, :cond_19

    cmp-long v13, v11, v9

    if-ltz v13, :cond_19

    const-wide/32 v13, 0x200a260

    cmp-long v15, v11, v13

    if-gtz v15, :cond_19

    sub-long v15, v11, v9

    const-wide/16 v17, 0xbc

    rem-long v15, v15, v17

    const-wide/16 v19, 0x0

    cmp-long v15, v15, v19

    if-eqz v15, :cond_1

    goto/16 :goto_c

    .line 62
    :cond_1
    const/16 v15, 0x810

    invoke-static {v4, v15}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v15

    .line 63
    cmp-long v4, v15, v11

    if-ltz v4, :cond_2

    cmp-long v4, v15, v13

    if-gtz v4, :cond_2

    sub-long v9, v15, v9

    rem-long v9, v9, v17

    cmp-long v4, v9, v19

    if-nez v4, :cond_2

    .line 64
    move-wide v11, v15

    .line 65
    :cond_2
    const/16 v4, 0x4460

    :goto_0
    add-int/lit16 v9, v4, 0xbc

    int-to-long v13, v9

    sub-long v15, v11, v1

    cmp-long v10, v13, v15

    if-gtz v10, :cond_18

    .line 66
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v10

    and-int/lit16 v10, v10, 0x3fff

    .line 67
    if-nez v10, :cond_3

    move-object/from16 v15, p1

    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto/16 :goto_b

    .line 68
    :cond_3
    add-int/lit8 v13, v4, 0x3c

    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v13

    .line 69
    const-wide/32 v15, 0x2000158

    cmp-long v15, v13, v15

    if-ltz v15, :cond_17

    const-wide/16 v15, 0x30

    add-long/2addr v15, v13

    const-wide/32 v17, 0x2004000

    cmp-long v15, v15, v17

    if-lez v15, :cond_4

    move-object/from16 v15, p1

    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto/16 :goto_b

    .line 70
    :cond_4
    sub-long/2addr v13, v1

    long-to-int v13, v13

    .line 71
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object/from16 v15, p1

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    .line 72
    const/16 v16, 0x1

    const/16 v17, 0x0

    if-eqz v14, :cond_5

    move/from16 v26, v16

    goto :goto_1

    :cond_5
    move/from16 v26, v17

    .line 73
    :goto_1
    const/16 v1, 0x1de

    if-eq v10, v1, :cond_7

    const/16 v1, 0x1df

    if-ne v10, v1, :cond_6

    goto :goto_2

    :cond_6
    move/from16 v27, v17

    goto :goto_3

    :cond_7
    :goto_2
    move/from16 v27, v16

    .line 74
    :goto_3
    const/16 v1, 0x1e2

    if-lt v10, v1, :cond_8

    const/16 v1, 0x1e8

    if-gt v10, v1, :cond_8

    move/from16 v1, v16

    goto :goto_4

    :cond_8
    move/from16 v1, v17

    .line 75
    :goto_4
    if-nez v26, :cond_9

    if-nez v27, :cond_9

    if-nez v1, :cond_9

    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto/16 :goto_b

    .line 76
    :cond_9
    const/4 v1, -0x1

    if-eqz v26, :cond_a

    add-int/lit8 v2, v13, 0x1c

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v2

    goto :goto_5

    :cond_a
    move v2, v1

    .line 77
    :goto_5
    if-eqz v26, :cond_b

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-eq v2, v14, :cond_b

    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto/16 :goto_b

    .line 78
    :cond_b
    if-eqz v26, :cond_c

    add-int/lit8 v1, v13, 0x18

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->i32([BI)I

    move-result v1

    .line 79
    :cond_c
    if-eqz v26, :cond_e

    const v14, -0xffff

    if-lt v1, v14, :cond_d

    const v14, 0xffff

    if-le v1, v14, :cond_e

    :cond_d
    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto/16 :goto_b

    .line 80
    :cond_e
    if-eqz v27, :cond_f

    move/from16 v14, v17

    goto :goto_6

    :cond_f
    const/16 v14, 0x8

    :goto_6
    add-int/2addr v13, v14

    .line 81
    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->i32([BI)I

    move-result v14

    int-to-float v14, v14

    const/high16 v18, 0x47800000    # 65536.0f

    div-float v28, v14, v18

    add-int/lit8 v13, v13, 0x4

    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->i32([BI)I

    move-result v13

    int-to-float v13, v13

    div-float v29, v13, v18

    .line 82
    const/high16 v13, -0x3d000000    # -128.0f

    cmpg-float v14, v28, v13

    if-ltz v14, :cond_16

    cmpg-float v13, v29, v13

    if-ltz v13, :cond_16

    const/high16 v13, 0x46800000    # 16384.0f

    cmpl-float v14, v28, v13

    if-gtz v14, :cond_16

    cmpl-float v13, v29, v13

    if-lez v13, :cond_10

    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto/16 :goto_b

    .line 83
    :cond_10
    nop

    .line 84
    add-int/lit16 v13, v4, 0xac

    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v13

    .line 85
    cmp-long v18, v13, v5

    if-ltz v18, :cond_11

    const-wide/16 v21, 0x8

    add-long v23, v13, v21

    move/from16 v18, v9

    array-length v9, v7

    move-wide/from16 v34, v11

    int-to-long v11, v9

    add-long/2addr v11, v5

    cmp-long v9, v23, v11

    if-gtz v9, :cond_12

    sub-long/2addr v13, v5

    rem-long v11, v13, v21

    cmp-long v9, v11, v19

    if-nez v9, :cond_12

    .line 86
    long-to-int v9, v13

    add-int/lit8 v9, v9, 0x4

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v11

    move-wide/from16 v30, v11

    goto :goto_7

    .line 85
    :cond_11
    move/from16 v18, v9

    move-wide/from16 v34, v11

    .line 87
    :cond_12
    move-wide/from16 v30, v19

    :goto_7
    const-wide/32 v11, 0x3000000

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 88
    add-int/lit8 v13, v4, 0x38

    invoke-static {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v13

    sub-long/2addr v13, v11

    long-to-int v11, v13

    .line 89
    if-eqz v9, :cond_13

    if-ltz v11, :cond_13

    add-int/lit8 v12, v11, 0x4

    array-length v13, v9

    if-gt v12, v13, :cond_13

    add-int/lit8 v11, v11, 0x2

    invoke-static {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v9

    goto :goto_8

    :cond_13
    move/from16 v9, v17

    .line 90
    :goto_8
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;

    add-int/lit8 v4, v4, 0x54

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v25

    and-int/lit8 v4, v9, 0x10

    if-eqz v4, :cond_14

    move/from16 v32, v16

    goto :goto_9

    :cond_14
    move/from16 v32, v17

    :goto_9
    and-int/lit8 v4, v9, 0x20

    if-eqz v4, :cond_15

    move/from16 v33, v16

    goto :goto_a

    :cond_15
    move/from16 v33, v17

    :goto_a
    move-object/from16 v21, v11

    move/from16 v22, v10

    move/from16 v23, v2

    move/from16 v24, v1

    invoke-direct/range {v21 .. v33}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;-><init>(IIIIZZFFJZZ)V

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 82
    :cond_16
    move/from16 v18, v9

    move-wide/from16 v34, v11

    goto :goto_b

    .line 69
    :cond_17
    move-object/from16 v15, p1

    move/from16 v18, v9

    move-wide/from16 v34, v11

    .line 65
    :goto_b
    move/from16 v4, v18

    move-wide/from16 v11, v34

    const-wide/32 v1, 0x2000000

    goto/16 :goto_0

    .line 93
    :cond_18
    return-object v8

    .line 60
    :cond_19
    :goto_c
    return-object v8

    .line 57
    :cond_1a
    :goto_d
    return-object v8
.end method

.method public static playerFacing(Ljava/util/Map;Z)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;Z)Z"
        }
    .end annotation

    .line 96
    const-wide/32 v0, 0x2000000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const-wide/32 v1, 0x3000000

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 97
    if-eqz v0, :cond_4

    if-nez p0, :cond_0

    goto :goto_2

    .line 98
    :cond_0
    const/16 v3, 0x4460

    :goto_0
    add-int/lit16 v4, v3, 0xbc

    array-length v5, v0

    if-gt v4, v5, :cond_3

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x3fff

    const/16 v6, 0xb

    if-ne v5, v6, :cond_2

    .line 99
    add-int/lit8 v3, v3, 0x38

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u32([BI)J

    move-result-wide v5

    sub-long/2addr v5, v1

    long-to-int v3, v5

    .line 100
    if-ltz v3, :cond_2

    add-int/lit8 v5, v3, 0x4

    array-length v6, p0

    if-gt v5, v6, :cond_2

    add-int/lit8 v3, v3, 0x2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->u16([BI)I

    move-result p0

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0

    .line 98
    :cond_2
    move v3, v4

    goto :goto_0

    .line 102
    :cond_3
    return p1

    .line 97
    :cond_4
    :goto_2
    return p1
.end method

.method private static slice([BII)[B
    .locals 0

    .line 122
    add-int/2addr p2, p1

    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static snapshot(Ljava/lang/Object;)Ljava/util/Map;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .line 14
    const/4 v1, 0x0

    :try_start_0
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v2, Ljava/lang/Object;

    const-class v3, Ljava/lang/Object;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 15
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 16
    const-wide/32 v3, 0x80000a0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v4, 0x1e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 17
    const-wide/32 v3, 0x2025368

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v6, 0x818

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 18
    const-wide/32 v7, 0x2023130

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v9, 0x40

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v5, v10}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 19
    const-wide/32 v10, 0x2020bd8

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v12, 0x800

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v5, v13}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    const/4 v5, 0x0

    move v13, v5

    :goto_0
    const/16 v14, 0x4000

    const-wide/32 v15, 0x3000000

    const/16 v12, 0x1000

    if-ge v13, v14, :cond_0

    .line 21
    int-to-long v9, v13

    add-long/2addr v9, v15

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    add-int/lit16 v13, v13, 0x1000

    const/16 v9, 0x40

    const-wide/32 v10, 0x2020bd8

    const/16 v12, 0x800

    goto :goto_0

    .line 22
    :cond_0
    move v9, v5

    :goto_1
    const-wide/32 v10, 0x2000000

    const v13, 0xa260

    if-ge v9, v13, :cond_1

    .line 23
    int-to-long v14, v9

    add-long/2addr v14, v10

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    sub-int/2addr v13, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    add-int/lit16 v9, v9, 0x1000

    const/16 v14, 0x4000

    const-wide/32 v15, 0x3000000

    goto :goto_1

    .line 24
    :cond_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v9, "readBatch"

    const-class v14, Ljava/util/List;

    sget-object v15, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v14, v15}, [Ljava/lang/Class;

    move-result-object v14

    .line 25
    invoke-virtual {v0, v9, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-wide/16 v14, 0x64

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v2, v9}, [Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v9, p0

    invoke-virtual {v0, v9, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 26
    if-nez v0, :cond_2

    return-object v1

    .line 27
    :cond_2
    new-array v2, v13, [B

    .line 28
    move v9, v5

    :goto_2
    if-ge v9, v13, :cond_5

    .line 29
    sub-int v14, v13, v9

    invoke-static {v12, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 30
    int-to-long v12, v9

    add-long/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    .line 31
    if-eqz v12, :cond_4

    array-length v13, v12

    if-eq v13, v14, :cond_3

    goto :goto_3

    .line 32
    :cond_3
    invoke-static {v12, v5, v2, v9, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 28
    add-int/lit16 v9, v9, 0x1000

    const/16 v12, 0x1000

    const v13, 0xa260

    goto :goto_2

    .line 31
    :cond_4
    :goto_3
    return-object v1

    .line 34
    :cond_5
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 35
    const-wide/32 v7, 0x2020bd8

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 36
    if-eqz v3, :cond_a

    array-length v8, v3

    if-ne v8, v6, :cond_a

    if-eqz v4, :cond_a

    array-length v4, v4

    const/16 v6, 0x40

    if-ne v4, v6, :cond_a

    if-eqz v7, :cond_a

    array-length v4, v7

    const/16 v6, 0x800

    if-eq v4, v6, :cond_6

    goto :goto_6

    .line 38
    :cond_6
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 39
    const/16 v6, 0x4000

    new-array v7, v6, [B

    .line 40
    move v8, v5

    :goto_4
    if-ge v8, v6, :cond_9

    .line 41
    int-to-long v12, v8

    const-wide/32 v16, 0x3000000

    add-long v12, v12, v16

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 42
    if-eqz v9, :cond_8

    array-length v12, v9

    const/16 v13, 0x1000

    if-eq v12, v13, :cond_7

    goto :goto_5

    .line 43
    :cond_7
    invoke-static {v9, v5, v7, v8, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 40
    add-int/lit16 v8, v8, 0x1000

    goto :goto_4

    .line 42
    :cond_8
    :goto_5
    return-object v1

    .line 45
    :cond_9
    const-wide/32 v5, 0x3000000

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    const-wide/32 v5, 0x2000034

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v5, 0x34

    const/16 v6, 0x8

    invoke-static {v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->slice([BII)[B

    move-result-object v5

    invoke-interface {v4, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    const-wide/32 v5, 0x20045d8

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v5, 0x45d8

    const/4 v6, 0x1

    invoke-static {v2, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->slice([BII)[B

    move-result-object v2

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    const-wide/32 v5, 0x20253fc

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v2, 0x94

    const/4 v5, 0x2

    invoke-static {v3, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->slice([BII)[B

    move-result-object v2

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    return-object v4

    .line 37
    :cond_a
    :goto_6
    return-object v1

    .line 51
    :catch_0
    move-exception v0

    return-object v1
.end method

.method public static u16([BI)I
    .locals 1

    .line 119
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .locals 2

    .line 121
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;->i32([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method
