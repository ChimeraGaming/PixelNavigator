.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;
.super Ljava/lang/Object;
.source "DsvEntities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ariaBoss(I)Z
    .locals 1

    .line 86
    const/16 v0, 0x21

    if-eq p0, v0, :cond_1

    const/16 v0, 0x36

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x45

    if-eq p0, v0, :cond_1

    const/16 v0, 0x6a

    if-lt p0, v0, :cond_0

    const/16 v0, 0x70

    if-gt p0, v0, :cond_0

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

.method private static i32([BI)I
    .locals 1

    .line 90
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method public static parse([BZFFLjava/util/Map;)Ljava/util/List;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BZFF",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;",
            ">;"
        }
    .end annotation

    .line 42
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 43
    if-eqz p1, :cond_0

    const/16 v2, 0x80

    goto :goto_0

    :cond_0
    const/16 v2, 0x84

    .line 44
    :goto_0
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    add-int v5, v4, v2

    array-length v6, v0

    if-gt v5, v6, :cond_27

    .line 45
    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v6

    int-to-long v6, v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    const-wide/16 v8, -0x2

    and-long/2addr v6, v8

    .line 46
    const-wide/16 v10, 0x0

    cmp-long v10, v6, v10

    if-nez v10, :cond_1

    move-object/from16 v12, p4

    goto/16 :goto_17

    .line 47
    :cond_1
    if-eqz p1, :cond_2

    const/16 v10, 0x3e

    goto :goto_2

    :cond_2
    const/16 v10, 0x36

    :goto_2
    add-int/2addr v10, v4

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    .line 48
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object/from16 v12, p4

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;

    .line 49
    const/4 v13, 0x1

    if-eqz v11, :cond_3

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    and-long/2addr v8, v14

    cmp-long v8, v8, v6

    if-nez v8, :cond_3

    move v15, v13

    goto :goto_3

    :cond_3
    move v15, v3

    .line 50
    :goto_3
    if-nez p1, :cond_4

    if-eqz v15, :cond_4

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->ariaBoss(I)Z

    move-result v8

    if-eqz v8, :cond_4

    move v8, v13

    goto :goto_4

    :cond_4
    move v8, v3

    .line 51
    :goto_4
    if-nez p1, :cond_5

    if-eqz v15, :cond_5

    add-int/lit8 v9, v4, 0x3e

    aget-byte v9, v0, v9

    and-int/lit8 v9, v9, 0x2

    if-eqz v9, :cond_5

    move/from16 v30, v13

    goto :goto_5

    :cond_5
    move/from16 v30, v3

    .line 52
    :goto_5
    if-nez p1, :cond_6

    add-int/lit8 v9, v4, 0x59

    aget-byte v9, v0, v9

    and-int/lit8 v9, v9, 0x2

    if-eqz v9, :cond_6

    move v9, v13

    goto :goto_6

    :cond_6
    move v9, v3

    .line 53
    :goto_6
    const-wide/32 v16, 0x80d61f4

    const-wide/32 v18, 0x80446d4

    if-eqz p1, :cond_9

    const-wide/32 v20, 0x80193b0

    cmp-long v11, v6, v20

    if-eqz v11, :cond_8

    const-wide/32 v20, 0x80192ac

    cmp-long v11, v6, v20

    if-nez v11, :cond_7

    goto :goto_7

    :cond_7
    move v11, v3

    goto :goto_9

    :cond_8
    :goto_7
    move v11, v13

    goto :goto_9

    .line 54
    :cond_9
    const-wide/32 v20, 0x8043dd0

    cmp-long v11, v6, v20

    if-eqz v11, :cond_b

    cmp-long v11, v6, v18

    if-eqz v11, :cond_b

    const-wide/32 v20, 0x8044840

    cmp-long v11, v6, v20

    if-eqz v11, :cond_b

    cmp-long v11, v6, v16

    if-nez v11, :cond_a

    goto :goto_8

    :cond_a
    move v11, v3

    goto :goto_9

    :cond_b
    :goto_8
    move v11, v13

    .line 55
    :goto_9
    if-eqz p1, :cond_c

    const-wide/32 v20, 0x8018f1c

    cmp-long v14, v6, v20

    if-nez v14, :cond_d

    goto :goto_a

    :cond_c
    const-wide/32 v20, 0x8045ee0

    cmp-long v14, v6, v20

    if-nez v14, :cond_d

    :goto_a
    move/from16 v20, v13

    goto :goto_b

    :cond_d
    move/from16 v20, v3

    .line 56
    :goto_b
    if-eqz p1, :cond_10

    const/16 v14, 0x1e

    if-ne v10, v14, :cond_e

    const-wide/32 v21, 0x8021d44

    cmp-long v14, v6, v21

    if-eqz v14, :cond_f

    :cond_e
    const/16 v14, 0x27

    if-ne v10, v14, :cond_10

    const-wide/32 v21, 0x80241dc

    cmp-long v14, v6, v21

    if-nez v14, :cond_10

    :cond_f
    move/from16 v21, v13

    goto :goto_c

    :cond_10
    move/from16 v21, v3

    .line 58
    :goto_c
    if-eqz p1, :cond_14

    const/16 v14, 0xa

    if-ne v10, v14, :cond_11

    const-wide/32 v22, 0x801db38

    cmp-long v14, v6, v22

    if-eqz v14, :cond_13

    :cond_11
    const/16 v14, 0xd

    if-ne v10, v14, :cond_12

    const-wide/32 v22, 0x801d6cc

    cmp-long v14, v6, v22

    if-eqz v14, :cond_13

    :cond_12
    const/16 v14, 0x14

    if-ne v10, v14, :cond_14

    const-wide/32 v22, 0x801dd10

    cmp-long v14, v6, v22

    if-nez v14, :cond_14

    :cond_13
    move/from16 v22, v13

    goto :goto_d

    :cond_14
    move/from16 v22, v3

    .line 60
    :goto_d
    if-nez v15, :cond_15

    if-nez v11, :cond_15

    if-nez v20, :cond_15

    if-nez v21, :cond_15

    if-nez v22, :cond_15

    goto/16 :goto_17

    .line 62
    :cond_15
    if-eqz v15, :cond_16

    add-int/lit8 v11, v4, 0x4

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v11

    if-nez v11, :cond_16

    if-nez v8, :cond_16

    if-nez v30, :cond_16

    goto/16 :goto_17

    .line 64
    :cond_16
    if-eqz v8, :cond_17

    add-int/lit8 v11, v4, 0x34

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->s16([BI)I

    move-result v11

    if-gtz v11, :cond_17

    if-nez v30, :cond_17

    goto/16 :goto_17

    .line 65
    :cond_17
    if-nez p1, :cond_1a

    if-nez v30, :cond_18

    add-int/lit8 v11, v4, 0x59

    aget-byte v11, v0, v11

    and-int/lit8 v11, v11, 0x8

    if-nez v11, :cond_26

    :cond_18
    if-nez v30, :cond_19

    if-nez v8, :cond_19

    add-int/lit8 v8, v4, 0x58

    aget-byte v8, v0, v8

    and-int/lit8 v8, v8, 0x20

    if-nez v8, :cond_26

    :cond_19
    if-eqz v30, :cond_1a

    if-nez v9, :cond_1a

    .line 66
    goto/16 :goto_17

    .line 67
    :cond_1a
    if-eqz p1, :cond_1b

    add-int/lit8 v8, v4, 0x61

    aget-byte v8, v0, v8

    and-int/lit8 v8, v8, 0x8

    if-eqz v8, :cond_1b

    goto/16 :goto_17

    .line 68
    :cond_1b
    if-eqz p1, :cond_1c

    const/16 v8, 0x48

    goto :goto_e

    :cond_1c
    const/16 v8, 0x40

    :goto_e
    add-int/2addr v8, v4

    .line 69
    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v9

    int-to-float v9, v9

    const/high16 v11, 0x47800000    # 65536.0f

    div-float/2addr v9, v11

    add-float v9, v9, p2

    .line 70
    add-int/lit8 v8, v8, 0x4

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v11

    add-float v8, v8, p3

    .line 71
    if-eqz p1, :cond_1d

    const/16 v11, 0x3a

    goto :goto_f

    :cond_1d
    const/16 v11, 0x32

    :goto_f
    add-int/2addr v11, v4

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->u16([BI)I

    move-result v11

    .line 73
    if-nez p1, :cond_1e

    cmp-long v14, v6, v18

    if-nez v14, :cond_1e

    add-int/lit8 v11, v11, 0x1

    .line 74
    :cond_1e
    if-nez p1, :cond_1f

    cmp-long v6, v6, v16

    if-nez v6, :cond_1f

    const/16 v10, 0xfe

    move v11, v3

    move/from16 v19, v10

    goto :goto_10

    .line 76
    :cond_1f
    move/from16 v19, v10

    :goto_10
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;

    .line 77
    if-eqz p1, :cond_20

    const/16 v7, 0x3f

    goto :goto_11

    :cond_20
    const/16 v7, 0x37

    :goto_11
    add-int/2addr v7, v4

    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v10, v4, 0xa

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    .line 78
    if-eqz p1, :cond_21

    add-int/lit8 v14, v4, 0x67

    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    move/from16 v25, v14

    goto :goto_12

    :cond_21
    move/from16 v25, v3

    :goto_12
    add-int/lit8 v14, v4, 0x4

    .line 79
    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v14

    if-eqz v14, :cond_22

    move/from16 v26, v13

    goto :goto_13

    :cond_22
    move/from16 v26, v3

    :goto_13
    add-int/lit8 v14, v4, 0x14

    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v27

    if-eqz p1, :cond_23

    add-int/lit8 v14, v4, 0x60

    aget-byte v14, v0, v14

    and-int/lit8 v14, v14, 0x20

    if-eqz v14, :cond_23

    move/from16 v28, v13

    goto :goto_14

    :cond_23
    move/from16 v28, v3

    .line 80
    :goto_14
    if-nez p1, :cond_24

    if-eqz v15, :cond_24

    add-int/lit8 v13, v4, 0x34

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->s16([BI)I

    move-result v13

    invoke-static {v3, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    goto :goto_15

    :cond_24
    const/4 v13, -0x1

    :goto_15
    move/from16 v29, v13

    if-eqz p1, :cond_25

    const/16 v13, 0x60

    goto :goto_16

    :cond_25
    const/16 v13, 0x58

    :goto_16
    add-int/2addr v4, v13

    aget-byte v31, v0, v4

    move-object v14, v6

    move/from16 v16, v20

    move/from16 v17, v21

    move/from16 v18, v22

    move/from16 v20, v11

    move/from16 v21, v9

    move/from16 v22, v8

    move/from16 v23, v7

    move/from16 v24, v10

    invoke-direct/range {v14 .. v31}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;-><init>(ZZZZIIFFIIIZIZIZI)V

    .line 76
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    :cond_26
    :goto_17
    move v4, v5

    goto/16 :goto_1

    .line 82
    :cond_27
    return-object v1
.end method

.method public static read(Ljava/lang/Object;ZJLjava/util/Map;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "ZJ",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities$Entity;",
            ">;"
        }
    .end annotation

    .line 14
    move/from16 v0, p1

    if-eqz v0, :cond_0

    const/16 v1, 0x80

    goto :goto_0

    :cond_0
    const/16 v1, 0x84

    :goto_0
    if-eqz v0, :cond_1

    const/16 v2, 0x14

    goto :goto_1

    :cond_1
    const/16 v2, 0x1b

    :goto_1
    if-eqz v0, :cond_2

    const/16 v3, 0xf0

    goto :goto_2

    :cond_2
    const/16 v3, 0xe0

    .line 15
    :goto_2
    if-eqz v0, :cond_3

    const-wide/32 v4, 0x2000418

    goto :goto_3

    :cond_3
    const-wide/32 v4, 0x20004e4

    :goto_3
    mul-int v6, v2, v1

    int-to-long v6, v6

    add-long/2addr v4, v6

    .line 16
    if-eqz v0, :cond_4

    const-wide/32 v6, 0x2000068

    goto :goto_4

    :cond_4
    const-wide/32 v6, 0x2000088

    .line 17
    :goto_4
    if-eqz v0, :cond_5

    const-wide/32 v8, 0x200a446

    goto :goto_5

    :cond_5
    const-wide/32 v8, 0x200a09a

    .line 18
    :goto_5
    sub-int/2addr v3, v2

    mul-int/2addr v3, v1

    .line 19
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "kotlin.Pair"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v10, Ljava/lang/Object;

    const-class v11, Ljava/lang/Object;

    filled-new-array {v10, v11}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 20
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 21
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/4 v12, 0x4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v11, v13}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/4 v13, 0x6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v11, v14}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    const/4 v14, 0x0

    :goto_6
    const/16 v15, 0x1000

    if-ge v14, v3, :cond_6

    .line 24
    int-to-long v11, v14

    add-long/2addr v11, v4

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    sub-int v12, v3, v14

    invoke-static {v15, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v11, v12}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    add-int/lit16 v14, v14, 0x1000

    const/4 v12, 0x4

    goto :goto_6

    .line 26
    :cond_6
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v11, "readBatch"

    const-class v12, Ljava/util/List;

    sget-object v14, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v12, v14}, [Ljava/lang/Class;

    move-result-object v12

    .line 27
    invoke-virtual {v2, v11, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-wide/16 v11, 0x64

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v11, p0

    invoke-virtual {v2, v11, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 28
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    new-array v8, v3, [B

    .line 29
    if-eqz v6, :cond_b

    array-length v9, v6

    const/4 v10, 0x4

    if-ne v9, v10, :cond_b

    const/4 v9, 0x0

    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->i32([BI)I

    move-result v6

    int-to-long v9, v6

    const-wide v11, 0xffffffffL

    and-long/2addr v9, v11

    cmp-long v6, v9, p2

    if-nez v6, :cond_b

    if-eqz v7, :cond_b

    array-length v6, v7

    if-eq v6, v13, :cond_7

    goto :goto_9

    .line 31
    :cond_7
    const/4 v9, 0x0

    :goto_7
    if-ge v9, v3, :cond_a

    .line 32
    int-to-long v10, v9

    add-long/2addr v10, v4

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 33
    sub-int v10, v3, v9

    invoke-static {v15, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 34
    if-eqz v6, :cond_9

    array-length v11, v6

    if-eq v11, v10, :cond_8

    goto :goto_8

    .line 35
    :cond_8
    const/4 v11, 0x0

    invoke-static {v6, v11, v8, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 31
    add-int/lit16 v9, v9, 0x1000

    goto :goto_7

    .line 34
    :cond_9
    :goto_8
    return-object v1

    .line 37
    :cond_a
    const/4 v2, 0x0

    invoke-static {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->s16([BI)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x4

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->s16([BI)I

    move-result v3

    int-to-float v3, v3

    move-object/from16 v4, p4

    invoke-static {v8, v0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->parse([BZFFLjava/util/Map;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 30
    :cond_b
    :goto_9
    return-object v1

    .line 38
    :catch_0
    move-exception v0

    return-object v1
.end method

.method private static s16([BI)I
    .locals 0

    .line 89
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/castlevaniadsv/DsvEntities;->u16([BI)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 84
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method
