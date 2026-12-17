.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;
.super Ljava/lang/Object;
.source "KingdomHeartsComFixedField.java"


# static fields
.field private static final DESCRIPTORS:[J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 10
    const/4 v0, 0x6

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->DESCRIPTORS:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x9856c90
        0x9856d34
        0x9856de4
        0x9856e88
        0x9856f14
        0x9856f64
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fixed([BI)F
    .locals 0

    .line 14
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide p0

    long-to-int p0, p0

    int-to-float p0, p0

    const/high16 p1, 0x43800000    # 256.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private static half([BI)I
    .locals 1

    .line 12
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z
    .locals 8

    .line 24
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomId()I

    move-result v1

    const/16 v2, 0xfc

    if-lt v1, v2, :cond_3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomId()I

    move-result v1

    const/16 v2, 0xfe

    if-le v1, v2, :cond_0

    goto :goto_1

    .line 25
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->DESCRIPTORS:[J

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-wide v4, v1, v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomDefinitionAddress()J

    move-result-wide v6

    cmp-long v4, v6, v4

    if-nez v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 26
    :cond_2
    return v0

    .line 24
    :cond_3
    :goto_1
    return v0
.end method

.method private static read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JILjava/util/Map;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "JI",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)[B"
        }
    .end annotation

    .line 41
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_0

    array-length v1, v0

    if-ne v1, p3, :cond_0

    return-object v0

    .line 42
    :cond_0
    const-wide/32 v0, 0x8000000

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-ltz v0, :cond_7

    if-ltz p3, :cond_7

    int-to-long v2, p3

    add-long/2addr v2, p1

    const-wide/32 v4, 0xa000000

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    goto :goto_3

    .line 43
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x400

    if-ge v3, p3, :cond_2

    new-instance v5, Lkotlin/Pair;

    int-to-long v6, v3

    add-long/2addr v6, p1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    sub-int v7, p3, v3

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v3, v3, 0x400

    goto :goto_0

    .line 44
    :cond_2
    const-wide/16 v5, 0x1f4

    invoke-virtual {p0, v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_3

    return-object v1

    :cond_3
    new-array v0, p3, [B

    .line 45
    move v3, v2

    :goto_1
    if-ge v3, p3, :cond_6

    sub-int v5, p3, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-long v6, v3

    add-long/2addr v6, p1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    if-eqz v6, :cond_5

    array-length v7, v6

    if-ge v7, v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {v6, v2, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit16 v3, v3, 0x400

    goto :goto_1

    :cond_5
    :goto_2
    return-object v1

    .line 46
    :cond_6
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p4, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 42
    :cond_7
    :goto_3
    return-object v1
.end method

.method public static readState(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;[B[BJ)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .locals 25

    .line 29
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v1, :cond_d

    array-length v4, v1

    const/16 v5, 0x74

    if-lt v4, v5, :cond_d

    if-eqz v2, :cond_d

    array-length v4, v2

    const/16 v5, 0x8

    if-lt v4, v5, :cond_d

    const-wide v6, 0x80000000L

    and-long v6, p3, v6

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-nez v4, :cond_0

    goto/16 :goto_7

    .line 30
    :cond_0
    const-wide/32 v6, 0x2039bb0

    const/16 v4, 0x10

    invoke-virtual {v0, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-eqz v6, :cond_c

    array-length v7, v6

    if-ge v7, v4, :cond_1

    goto/16 :goto_6

    .line 31
    :cond_1
    const/4 v4, 0x6

    aget-byte v4, v2, v4

    and-int/lit16 v13, v4, 0xff

    const/4 v4, 0x4

    aget-byte v7, v2, v4

    and-int/lit16 v11, v7, 0xff

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide v14

    const-wide/16 v16, 0x8

    and-long v14, v14, v16

    cmp-long v7, v14, v8

    const/4 v15, 0x0

    const/4 v14, 0x1

    if-eqz v7, :cond_2

    move v7, v14

    goto :goto_0

    :cond_2
    move v7, v15

    :goto_0
    const/16 v10, 0xe

    aget-byte v6, v6, v10

    invoke-static {v13, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->select(IZI)I

    move-result v6

    .line 32
    if-ltz v6, :cond_b

    if-lt v11, v10, :cond_3

    goto/16 :goto_5

    .line 33
    :cond_3
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->DESCRIPTORS:[J

    aget-wide v6, v7, v6

    const/16 v10, 0x26

    invoke-virtual {v0, v6, v7, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :cond_a

    array-length v12, v0

    if-ge v12, v10, :cond_4

    goto/16 :goto_4

    .line 34
    :cond_4
    const/16 v10, 0x24

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    const/16 v12, 0x25

    aget-byte v0, v0, v12

    and-int/lit16 v0, v0, 0xff

    if-lt v10, v14, :cond_9

    if-gt v10, v4, :cond_9

    if-lt v0, v14, :cond_9

    if-le v0, v4, :cond_5

    goto/16 :goto_3

    .line 35
    :cond_5
    const/16 v12, 0x18

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->fixed([BI)F

    move-result v21

    const/16 v12, 0x1c

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->fixed([BI)F

    move-result v22

    const/16 v12, 0x20

    invoke-static {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->fixed([BI)F

    move-result v23

    invoke-static {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->fixed([BI)F

    move-result v24

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->fixed([BI)F

    move-result v4

    .line 36
    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-static/range {v23 .. v23}, Ljava/lang/Float;->isFinite(F)Z

    move-result v12

    if-eqz v12, :cond_8

    sub-float v12, v21, v24

    const/high16 v16, -0x3d800000    # -64.0f

    cmpg-float v17, v12, v16

    if-ltz v17, :cond_8

    const/high16 v17, 0x43980000    # 304.0f

    cmpl-float v12, v12, v17

    if-gtz v12, :cond_8

    add-float v12, v22, v23

    sub-float/2addr v12, v4

    cmpg-float v16, v12, v16

    if-ltz v16, :cond_8

    const/high16 v16, 0x43600000    # 224.0f

    cmpl-float v12, v12, v16

    if-lez v12, :cond_6

    goto :goto_2

    .line 37
    :cond_6
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    const/4 v12, 0x5

    aget-byte v12, v2, v12

    and-int/lit16 v12, v12, 0xff

    const/4 v14, 0x2

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result v14

    mul-int/lit8 v19, v10, 0x8

    mul-int/lit8 v20, v0, 0x8

    const-wide/16 v17, 0x0

    move-object v10, v3

    const/4 v0, 0x1

    move v2, v15

    move-wide/from16 v15, v17

    move-wide/from16 v17, v6

    invoke-direct/range {v10 .. v20}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;-><init>(IIIIJJII)V

    .line 38
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    const/16 v6, 0x2c

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x70

    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide v10

    const-wide/16 v12, 0x3000

    and-long/2addr v10, v12

    const-wide/16 v12, 0x2084

    and-long v12, p3, v12

    or-long/2addr v10, v12

    cmp-long v1, v10, v8

    if-eqz v1, :cond_7

    goto :goto_1

    :cond_7
    move v0, v2

    :goto_1
    move-object/from16 v16, v5

    move-object/from16 v17, v3

    move/from16 v18, v21

    move/from16 v19, v22

    move/from16 v20, v23

    move/from16 v21, v24

    move/from16 v22, v4

    move/from16 v23, v6

    move/from16 v24, v0

    invoke-direct/range {v16 .. v24}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;FFFFFIZ)V

    return-object v5

    .line 36
    :cond_8
    :goto_2
    return-object v3

    .line 34
    :cond_9
    :goto_3
    return-object v3

    .line 33
    :cond_a
    :goto_4
    return-object v3

    .line 32
    :cond_b
    :goto_5
    return-object v3

    .line 30
    :cond_c
    :goto_6
    return-object v3

    .line 29
    :cond_d
    :goto_7
    return-object v3
.end method

.method public static render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .locals 36

    .line 49
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomDefinitionAddress()J

    move-result-wide v3

    const/16 v5, 0x26

    invoke-static {v0, v3, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JILjava/util/Map;)[B

    move-result-object v3

    if-nez v3, :cond_1

    return-object v2

    .line 50
    :cond_1
    const/16 v4, 0x24

    aget-byte v4, v3, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x25

    aget-byte v5, v3, v5

    and-int/lit16 v5, v5, 0xff

    const/4 v6, 0x1

    if-lt v4, v6, :cond_23

    const/4 v7, 0x4

    if-gt v4, v7, :cond_23

    if-lt v5, v6, :cond_23

    if-le v5, v7, :cond_2

    move-object v0, v2

    goto/16 :goto_15

    .line 51
    :cond_2
    mul-int/lit16 v10, v4, 0x100

    mul-int/lit16 v8, v5, 0x100

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result v9

    const/16 v11, 0x20

    if-lt v9, v11, :cond_22

    const/16 v12, 0x200

    if-gt v9, v12, :cond_22

    and-int/lit8 v12, v9, 0x1

    if-eqz v12, :cond_3

    move-object v0, v2

    goto/16 :goto_14

    .line 52
    :cond_3
    const/4 v12, 0x0

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide v13

    invoke-static {v0, v13, v14, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JILjava/util/Map;)[B

    move-result-object v13

    if-nez v13, :cond_4

    return-object v2

    :cond_4
    const/4 v14, 0x2

    div-int/2addr v9, v14

    new-array v15, v9, [I

    .line 53
    move v6, v12

    :goto_0
    const/4 v11, 0x3

    if-ge v6, v9, :cond_5

    mul-int/lit8 v7, v6, 0x2

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result v7

    and-int/lit8 v19, v7, 0x1f

    shl-int/lit8 v19, v19, 0x13

    const/high16 v20, -0x1000000

    or-int v19, v19, v20

    shr-int/lit8 v20, v7, 0x5

    and-int/lit8 v20, v20, 0x1f

    shl-int/lit8 v20, v20, 0xb

    or-int v19, v19, v20

    shr-int/lit8 v7, v7, 0xa

    and-int/lit8 v7, v7, 0x1f

    shl-int/2addr v7, v11

    or-int v7, v19, v7

    aput v7, v15, v6

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x4

    const/16 v11, 0x20

    goto :goto_0

    .line 54
    :cond_5
    aget v6, v15, v12

    mul-int v7, v10, v8

    new-array v13, v7, [I

    invoke-static {v13, v6}, Ljava/util/Arrays;->fill([II)V

    .line 55
    move v6, v12

    :goto_1
    if-ge v6, v11, :cond_1a

    .line 56
    mul-int/lit8 v19, v6, 0x4

    add-int/lit8 v11, v19, 0x18

    move-object/from16 v21, v13

    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide v12

    if-ne v6, v14, :cond_6

    const/16 v11, 0x10

    goto :goto_2

    :cond_6
    const/16 v11, 0x8

    :goto_2
    move/from16 v25, v7

    move/from16 v24, v8

    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide v7

    if-ne v6, v14, :cond_7

    const/16 v11, 0x14

    goto :goto_3

    :cond_7
    const/16 v11, 0xc

    :goto_3
    invoke-static {v3, v11}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result v11

    const-wide/16 v26, 0x0

    cmp-long v28, v12, v26

    if-eqz v28, :cond_19

    cmp-long v28, v7, v26

    if-eqz v28, :cond_19

    if-nez v11, :cond_8

    move-object/from16 v30, v1

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    move/from16 v28, v14

    const/16 v17, 0x20

    const/16 v18, 0x4

    goto/16 :goto_f

    .line 57
    :cond_8
    const v14, 0x8000

    if-le v11, v14, :cond_9

    return-object v2

    :cond_9
    invoke-static {v0, v7, v8, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JILjava/util/Map;)[B

    move-result-object v7

    mul-int v8, v4, v5

    const/4 v11, 0x4

    mul-int/2addr v8, v11

    invoke-static {v0, v12, v13, v8, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JILjava/util/Map;)[B

    move-result-object v8

    if-eqz v7, :cond_18

    if-nez v8, :cond_a

    goto/16 :goto_e

    .line 58
    :cond_a
    const/4 v11, 0x0

    :goto_4
    if-ge v11, v5, :cond_17

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v4, :cond_16

    .line 59
    mul-int v13, v11, v4

    add-int/2addr v13, v12

    const/4 v14, 0x4

    mul-int/2addr v13, v14

    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->word([BI)J

    move-result-wide v13

    cmp-long v29, v13, v26

    if-nez v29, :cond_b

    move-object/from16 v30, v1

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    const/16 v17, 0x20

    const/16 v18, 0x4

    const/16 v22, 0x10

    const/16 v28, 0x2

    goto/16 :goto_d

    :cond_b
    const/16 v2, 0x800

    invoke-static {v0, v13, v14, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->read(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JILjava/util/Map;)[B

    move-result-object v2

    if-nez v2, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 60
    :cond_c
    const/4 v13, 0x0

    :goto_6
    const/16 v14, 0x20

    if-ge v13, v14, :cond_15

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v14, :cond_14

    .line 61
    mul-int/lit8 v14, v13, 0x20

    add-int/2addr v14, v0

    const/16 v28, 0x2

    mul-int/lit8 v14, v14, 0x2

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result v14

    move-object/from16 v30, v1

    and-int/lit16 v1, v14, 0x3ff

    ushr-int/lit8 v31, v14, 0xc

    const/16 v22, 0x10

    mul-int/lit8 v31, v31, 0x10

    const/16 v17, 0x20

    mul-int/lit8 v1, v1, 0x20

    move-object/from16 v32, v2

    add-int/lit8 v2, v1, 0x1f

    move-object/from16 v33, v3

    array-length v3, v7

    if-lt v2, v3, :cond_d

    const/4 v0, 0x0

    return-object v0

    .line 62
    :cond_d
    const/4 v2, 0x0

    :goto_8
    const/16 v3, 0x8

    if-ge v2, v3, :cond_13

    move/from16 v23, v4

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v3, :cond_12

    .line 63
    and-int/lit16 v3, v14, 0x400

    if-eqz v3, :cond_e

    rsub-int/lit8 v3, v4, 0x7

    goto :goto_a

    :cond_e
    move v3, v4

    :goto_a
    move/from16 v34, v5

    and-int/lit16 v5, v14, 0x800

    if-eqz v5, :cond_f

    rsub-int/lit8 v5, v2, 0x7

    goto :goto_b

    :cond_f
    move v5, v2

    :goto_b
    const/16 v18, 0x4

    mul-int/lit8 v5, v5, 0x4

    add-int/2addr v5, v1

    div-int/lit8 v35, v3, 0x2

    add-int v5, v5, v35

    aget-byte v5, v7, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v16, 0x1

    and-int/lit8 v3, v3, 0x1

    mul-int/lit8 v3, v3, 0x4

    ushr-int v3, v5, v3

    and-int/lit8 v3, v3, 0xf

    .line 64
    if-eqz v3, :cond_11

    add-int v3, v31, v3

    if-lt v3, v9, :cond_10

    const/4 v0, 0x0

    return-object v0

    :cond_10
    mul-int/lit16 v5, v11, 0x100

    mul-int/lit8 v35, v13, 0x8

    add-int v5, v5, v35

    add-int/2addr v5, v2

    mul-int/2addr v5, v10

    move/from16 v35, v1

    mul-int/lit16 v1, v12, 0x100

    add-int/2addr v5, v1

    mul-int/lit8 v1, v0, 0x8

    add-int/2addr v5, v1

    add-int/2addr v5, v4

    aget v1, v15, v3

    aput v1, v21, v5

    goto :goto_c

    :cond_11
    move/from16 v35, v1

    .line 62
    :goto_c
    add-int/lit8 v4, v4, 0x1

    move/from16 v5, v34

    move/from16 v1, v35

    const/16 v3, 0x8

    goto :goto_9

    :cond_12
    move/from16 v35, v1

    move/from16 v34, v5

    const/16 v18, 0x4

    add-int/lit8 v2, v2, 0x1

    move/from16 v4, v23

    goto :goto_8

    .line 60
    :cond_13
    move/from16 v23, v4

    move/from16 v34, v5

    const/16 v18, 0x4

    add-int/lit8 v0, v0, 0x1

    move/from16 v14, v17

    move-object/from16 v1, v30

    move-object/from16 v2, v32

    move-object/from16 v3, v33

    goto/16 :goto_7

    :cond_14
    move-object/from16 v30, v1

    move-object/from16 v32, v2

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    move/from16 v17, v14

    const/16 v18, 0x4

    const/16 v22, 0x10

    const/16 v28, 0x2

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_6

    :cond_15
    move-object/from16 v30, v1

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    move/from16 v17, v14

    const/16 v18, 0x4

    const/16 v22, 0x10

    const/16 v28, 0x2

    .line 58
    :goto_d
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move/from16 v4, v23

    move-object/from16 v1, v30

    move-object/from16 v3, v33

    move/from16 v5, v34

    const/4 v2, 0x0

    goto/16 :goto_5

    :cond_16
    move-object/from16 v30, v1

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    const/16 v17, 0x20

    const/16 v18, 0x4

    const/16 v22, 0x10

    const/16 v28, 0x2

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    goto/16 :goto_4

    :cond_17
    move-object/from16 v30, v1

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    const/16 v17, 0x20

    const/16 v18, 0x4

    const/16 v28, 0x2

    goto :goto_f

    .line 57
    :cond_18
    :goto_e
    const/4 v0, 0x0

    return-object v0

    .line 56
    :cond_19
    move-object/from16 v30, v1

    move-object/from16 v33, v3

    move/from16 v23, v4

    move/from16 v34, v5

    move/from16 v28, v14

    const/16 v17, 0x20

    const/16 v18, 0x4

    .line 55
    :goto_f
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v13, v21

    move/from16 v4, v23

    move/from16 v8, v24

    move/from16 v7, v25

    move/from16 v14, v28

    move-object/from16 v1, v30

    move-object/from16 v3, v33

    move/from16 v5, v34

    const/4 v2, 0x0

    const/4 v11, 0x3

    const/4 v12, 0x0

    goto/16 :goto_1

    .line 69
    :cond_1a
    move/from16 v25, v7

    move/from16 v24, v8

    move-object/from16 v21, v13

    const/4 v0, 0x0

    aget v1, v21, v0

    add-int/lit8 v2, v10, -0x1

    aget v2, v21, v2

    if-ne v2, v1, :cond_1b

    add-int/lit8 v8, v24, -0x1

    mul-int/2addr v8, v10

    aget v2, v21, v8

    if-ne v2, v1, :cond_1b

    const/4 v2, 0x1

    add-int/lit8 v7, v25, -0x1

    aget v2, v21, v7

    if-ne v2, v1, :cond_1b

    const/4 v2, 0x1

    goto :goto_10

    :cond_1b
    move v2, v0

    .line 70
    :goto_10
    const/4 v3, -0x1

    move v5, v0

    move v4, v3

    move v6, v10

    move/from16 v7, v24

    :goto_11
    move/from16 v8, v24

    if-ge v5, v8, :cond_1f

    move v9, v0

    :goto_12
    if-ge v9, v10, :cond_1e

    if-eqz v2, :cond_1c

    mul-int v11, v5, v10

    add-int/2addr v11, v9

    aget v11, v21, v11

    if-eq v11, v1, :cond_1d

    :cond_1c
    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_1d
    add-int/lit8 v9, v9, 0x1

    goto :goto_12

    :cond_1e
    add-int/lit8 v5, v5, 0x1

    move/from16 v24, v8

    goto :goto_11

    .line 71
    :cond_1f
    if-lt v3, v6, :cond_21

    if-ge v4, v7, :cond_20

    goto :goto_13

    :cond_20
    sub-int/2addr v3, v6

    const/4 v0, 0x1

    add-int/lit8 v11, v3, 0x1

    sub-int/2addr v4, v7

    add-int/lit8 v12, v4, 0x1

    mul-int v0, v7, v10

    add-int v9, v0, v6

    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v8, v21

    invoke-static/range {v8 .. v13}, Landroid/graphics/Bitmap;->createBitmap([IIIIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 72
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    move-object/from16 v2, p1

    invoke-direct {v1, v2, v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;Landroid/graphics/Bitmap;II)V

    return-object v1

    .line 71
    :cond_21
    :goto_13
    const/4 v0, 0x0

    return-object v0

    .line 51
    :cond_22
    move-object v0, v2

    :goto_14
    return-object v0

    .line 50
    :cond_23
    move-object v0, v2

    :goto_15
    return-object v0
.end method

.method public static select(IZI)I
    .locals 4

    .line 16
    const/16 v0, 0xfc

    if-lt p0, v0, :cond_8

    const/16 v0, 0xfe

    if-le p0, v0, :cond_0

    goto :goto_0

    .line 17
    :cond_0
    const/4 v1, 0x2

    const/16 v2, 0xfd

    if-eqz p1, :cond_1

    if-ne p0, v2, :cond_1

    return v1

    .line 18
    :cond_1
    const/4 v3, 0x1

    if-eqz p1, :cond_3

    if-ne p0, v0, :cond_3

    if-nez p2, :cond_2

    const/4 v3, 0x5

    :cond_2
    return v3

    .line 19
    :cond_3
    if-ne p0, v2, :cond_5

    const/16 p0, 0xc

    if-ne p2, p0, :cond_4

    const/4 v1, 0x3

    :cond_4
    return v1

    .line 20
    :cond_5
    if-ne p0, v0, :cond_7

    if-nez p2, :cond_6

    const/4 v3, 0x0

    :cond_6
    return v3

    .line 21
    :cond_7
    const/4 p0, 0x4

    return p0

    .line 16
    :cond_8
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 13
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComFixedField;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
