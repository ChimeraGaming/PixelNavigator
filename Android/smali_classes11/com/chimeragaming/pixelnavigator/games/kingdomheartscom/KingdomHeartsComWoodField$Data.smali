.class final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;
.super Ljava/lang/Object;
.source "KingdomHeartsComWoodField.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Data"
.end annotation


# instance fields
.field animatedCells:[I

.field bitmap:Landroid/graphics/Bitmap;

.field entries:[[I

.field frames:[[[B

.field palette:[I

.field phase:I

.field renderedPhase:I

.field tiles:[B

.field upperTiles:[B


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->renderedPhase:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$1;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;-><init>()V

    return-void
.end method


# virtual methods
.method cell(I[III)V
    .locals 15

    .line 73
    move-object v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    mul-int v4, v3, p4

    add-int v4, p3, v4

    add-int/lit8 v5, v4, 0x8

    invoke-static {v1, v4, v5, v2}, Ljava/util/Arrays;->fill([IIII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 74
    :cond_0
    move v3, v2

    :goto_1
    const/4 v5, 0x3

    if-ge v3, v5, :cond_7

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->entries:[[I

    aget-object v5, v5, v3

    aget v5, v5, p1

    and-int/lit16 v6, v5, 0x3ff

    ushr-int/lit8 v7, v5, 0xc

    mul-int/lit8 v7, v7, 0x10

    const/4 v8, 0x1

    if-ne v3, v8, :cond_1

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->upperTiles:[B

    goto :goto_2

    :cond_1
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->tiles:[B

    .line 75
    :goto_2
    move v10, v2

    :goto_3
    if-ge v10, v4, :cond_6

    move v11, v2

    :goto_4
    if-ge v11, v4, :cond_5

    and-int/lit16 v12, v5, 0x400

    if-eqz v12, :cond_2

    rsub-int/lit8 v12, v11, 0x7

    goto :goto_5

    :cond_2
    move v12, v11

    :goto_5
    and-int/lit16 v13, v5, 0x800

    if-eqz v13, :cond_3

    rsub-int/lit8 v13, v10, 0x7

    goto :goto_6

    :cond_3
    move v13, v10

    :goto_6
    mul-int/lit8 v14, v6, 0x20

    mul-int/lit8 v13, v13, 0x4

    add-int/2addr v14, v13

    div-int/lit8 v13, v12, 0x2

    add-int/2addr v14, v13

    aget-byte v13, v9, v14

    and-int/lit16 v13, v13, 0xff

    and-int/2addr v12, v8

    mul-int/lit8 v12, v12, 0x4

    ushr-int v12, v13, v12

    and-int/lit8 v12, v12, 0xf

    if-eqz v12, :cond_4

    mul-int v13, v10, p4

    add-int v13, p3, v13

    add-int/2addr v13, v11

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->palette:[I

    add-int/2addr v12, v7

    aget v12, v14, v12

    aput v12, v1, v13

    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 74
    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 77
    :cond_7
    return-void
.end method

.method load(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Z
    .locals 27

    .line 62
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->entries:[[I

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    return v3

    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->loadFrames(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_1

    return v4

    .line 63
    :cond_1
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    const-wide/32 v5, 0x96fc6e0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v8, 0x18

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/32 v7, 0x97a2ed8

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const v10, 0x8000

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v2, v9, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/32 v11, 0x97aaed8

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v13, 0x3ea0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v2, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/32 v14, 0x9849898

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v13, 0x200

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$300()[J

    move-result-object v3

    array-length v9, v3

    move v13, v4

    :goto_0
    if-ge v13, v9, :cond_2

    aget-wide v17, v3, v13

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/16 v12, 0x240

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v2, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    const-wide/32 v11, 0x97aaed8

    goto :goto_0

    .line 64
    :cond_2
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$200(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    if-nez v2, :cond_3

    return v4

    :cond_3
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$400([BI)J

    move-result-wide v5

    cmp-long v5, v5, v7

    if-nez v5, :cond_16

    const/4 v5, 0x4

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$500([BI)I

    move-result v6

    if-ne v6, v10, :cond_16

    const/16 v6, 0x8

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$400([BI)J

    move-result-wide v11

    cmp-long v6, v11, v14

    if-nez v6, :cond_16

    const/16 v6, 0x10

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$400([BI)J

    move-result-wide v11

    const-wide/32 v17, 0x97aaed8

    cmp-long v9, v11, v17

    if-nez v9, :cond_16

    const/16 v9, 0x16

    aget-byte v9, v3, v9

    and-int/lit16 v9, v9, 0xff

    if-ne v9, v6, :cond_16

    const/16 v9, 0x17

    aget-byte v3, v3, v9

    and-int/lit16 v3, v3, 0xff

    const/16 v9, 0x9

    if-eq v3, v9, :cond_4

    goto/16 :goto_c

    .line 65
    :cond_4
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$300()[J

    move-result-object v11

    array-length v12, v11

    move v13, v4

    :goto_1
    if-ge v13, v12, :cond_8

    aget-wide v17, v11, v13

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    move v14, v4

    :goto_2
    const/16 v15, 0x90

    if-ge v14, v15, :cond_7

    mul-int/lit8 v15, v14, 0x4

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$400([BI)J

    move-result-wide v19

    const-wide/32 v21, 0x8000000

    cmp-long v15, v19, v21

    if-ltz v15, :cond_6

    const-wide/16 v21, 0x800

    add-long v21, v19, v21

    const-wide/32 v23, 0xa000000

    cmp-long v15, v21, v23

    if-lez v15, :cond_5

    goto :goto_3

    :cond_5
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 v19, 0x800

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v3, v15, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v14, 0x1

    const-wide/32 v7, 0x97a2ed8

    goto :goto_2

    :cond_6
    :goto_3
    return v4

    :cond_7
    add-int/lit8 v13, v13, 0x1

    const-wide/32 v7, 0x97a2ed8

    const v10, 0x8000

    const-wide/32 v14, 0x9849898

    goto :goto_1

    .line 66
    :cond_8
    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$200(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    if-nez v1, :cond_9

    return v4

    :cond_9
    const/4 v3, 0x2

    new-array v7, v3, [I

    const v8, 0x24000

    const/4 v10, 0x1

    aput v8, v7, v10

    const/4 v8, 0x3

    aput v8, v7, v4

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[I

    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 67
    move v11, v4

    :goto_4
    if-ge v11, v8, :cond_13

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$300()[J

    move-result-object v12

    aget-wide v13, v12, v11

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    const/4 v13, 0x1

    if-ne v11, v13, :cond_a

    const/16 v13, 0x3ea0

    goto :goto_5

    :cond_a
    const v13, 0x8000

    :goto_5
    const/16 v14, 0x20

    div-int/2addr v13, v14

    move v15, v4

    :goto_6
    if-ge v15, v9, :cond_12

    move v9, v4

    :goto_7
    if-ge v9, v6, :cond_11

    mul-int/lit8 v22, v15, 0x10

    add-int v22, v22, v9

    mul-int/lit8 v6, v22, 0x4

    invoke-static {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$400([BI)J

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    move v5, v4

    :goto_8
    if-ge v5, v14, :cond_10

    move v8, v4

    :goto_9
    if-ge v8, v14, :cond_f

    mul-int/lit8 v24, v5, 0x20

    add-int v24, v24, v8

    mul-int/lit8 v14, v24, 0x2

    invoke-static {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$500([BI)I

    move-result v14

    and-int/lit16 v3, v14, 0x3ff

    mul-int/lit8 v26, v15, 0x20

    add-int v4, v26, v5

    move-object/from16 v26, v1

    const/16 v1, 0x200

    mul-int/2addr v4, v1

    mul-int/lit8 v16, v9, 0x20

    add-int v4, v4, v16

    add-int/2addr v4, v8

    if-lt v3, v13, :cond_b

    const/4 v1, 0x0

    return v1

    :cond_b
    aget-object v16, v7, v11

    aput v14, v16, v4

    const/4 v14, 0x1

    if-eq v11, v14, :cond_e

    const/16 v14, 0x104

    if-lt v3, v14, :cond_c

    const/16 v14, 0x116

    if-lt v3, v14, :cond_d

    :cond_c
    const/16 v14, 0x1c4

    if-lt v3, v14, :cond_e

    const/16 v14, 0x1d6

    if-ge v3, v14, :cond_e

    :cond_d
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_e
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, v26

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/16 v14, 0x20

    goto :goto_9

    :cond_f
    move-object/from16 v26, v1

    const/16 v1, 0x200

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v26

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v8, 0x3

    const/16 v14, 0x20

    goto :goto_8

    :cond_10
    move-object/from16 v26, v1

    const/16 v1, 0x200

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v26

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/16 v6, 0x10

    const/4 v8, 0x3

    const/16 v14, 0x20

    goto :goto_7

    :cond_11
    move-object/from16 v26, v1

    const/16 v1, 0x200

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, v26

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/16 v6, 0x10

    const/4 v8, 0x3

    const/16 v9, 0x9

    const/16 v14, 0x20

    goto/16 :goto_6

    :cond_12
    move-object/from16 v26, v1

    const/16 v1, 0x200

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v26

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/16 v6, 0x10

    const/4 v8, 0x3

    const/16 v9, 0x9

    goto/16 :goto_4

    .line 68
    :cond_13
    const-wide/32 v3, 0x97a2ed8

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->tiles:[B

    const-wide/32 v3, 0x97aaed8

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->upperTiles:[B

    const-wide/32 v3, 0x9849898

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const/16 v2, 0x100

    new-array v3, v2, [I

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->palette:[I

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_14

    mul-int/lit8 v4, v3, 0x2

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$500([BI)I

    move-result v4

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->palette:[I

    and-int/lit8 v6, v4, 0x1f

    shl-int/lit8 v6, v6, 0x13

    const/high16 v8, -0x1000000

    or-int/2addr v6, v8

    shr-int/lit8 v8, v4, 0x5

    and-int/lit8 v8, v8, 0x1f

    shl-int/lit8 v8, v8, 0xb

    or-int/2addr v6, v8

    shr-int/lit8 v4, v4, 0xa

    and-int/lit8 v4, v4, 0x1f

    const/4 v8, 0x3

    shl-int/2addr v4, v8

    or-int/2addr v4, v6

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 69
    :cond_14
    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->animatedCells:[I

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->animatedCells:[I

    add-int/lit8 v5, v4, 0x1

    aput v2, v3, v4

    move v4, v5

    goto :goto_b

    :cond_15
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->entries:[[I

    const/4 v1, 0x1

    return v1

    .line 64
    :cond_16
    :goto_c
    const/4 v1, 0x0

    return v1
.end method

.method loadFrames(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Z
    .locals 13

    .line 57
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->frames:[[[B

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$100()[J

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x4

    if-ge v5, v3, :cond_2

    aget-wide v7, v2, v5

    move v9, v4

    :goto_1
    if-ge v9, v6, :cond_1

    mul-int/lit16 v10, v9, 0x400

    int-to-long v10, v10

    add-long/2addr v10, v7

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/16 v11, 0x240

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$200(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_3

    return v4

    .line 58
    :cond_3
    const/4 v0, 0x2

    new-array v2, v0, [I

    aput v6, v2, v1

    aput v0, v2, v4

    const-class v3, [B

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[[B

    move v3, v4

    :goto_2
    if-ge v3, v0, :cond_5

    move v5, v4

    :goto_3
    if-ge v5, v6, :cond_4

    aget-object v7, v2, v3

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$100()[J

    move-result-object v8

    aget-wide v9, v8, v3

    mul-int/lit16 v8, v5, 0x400

    int-to-long v11, v8

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    aput-object v8, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->frames:[[[B

    return v1
.end method

.method match([BI)I
    .locals 2

    .line 60
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->frames:[[[B

    aget-object v1, v1, p2

    aget-object v1, v1, v0

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method phase(I)V
    .locals 5

    .line 71
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->frames:[[[B

    const/4 v1, 0x0

    aget-object v0, v0, v1

    div-int/lit8 v2, p1, 0x4

    aget-object v0, v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->tiles:[B

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$600()[I

    move-result-object v3

    aget v3, v3, v1

    const/16 v4, 0x240

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->frames:[[[B

    const/4 v2, 0x1

    aget-object v0, v0, v2

    rem-int/lit8 p1, p1, 0x4

    aget-object p1, v0, p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->tiles:[B

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->access$600()[I

    move-result-object v3

    aget v2, v3, v2

    invoke-static {p1, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method render(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;I)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .locals 18

    .line 79
    move-object/from16 v0, p0

    move/from16 v1, p3

    if-ltz v1, :cond_6

    const/16 v2, 0x10

    if-ge v1, v2, :cond_6

    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->load(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 80
    :cond_0
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    .line 82
    :cond_1
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->renderedPhase:I

    if-eq v2, v1, :cond_3

    .line 83
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->phase(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x1

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    const/16 v5, 0x40

    new-array v5, v5, [I

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->animatedCells:[I

    array-length v15, v6

    move v14, v4

    :goto_0
    if-ge v14, v15, :cond_2

    aget v7, v6, v14

    invoke-virtual {v0, v7, v5, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->cell(I[III)V

    rem-int/lit16 v8, v7, 0x200

    mul-int/lit8 v11, v8, 0x8

    div-int/lit16 v7, v7, 0x200

    mul-int/lit8 v12, v7, 0x8

    const/16 v13, 0x8

    const/16 v16, 0x8

    const/4 v9, 0x0

    const/16 v10, 0x8

    move-object v7, v2

    move-object v8, v5

    move/from16 v17, v14

    move/from16 v14, v16

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    add-int/lit8 v14, v17, 0x1

    goto :goto_0

    :cond_2
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->renderedPhase:I

    goto :goto_4

    .line 82
    :cond_3
    :goto_1
    goto :goto_4

    .line 81
    :cond_4
    :goto_2
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->phase(I)V

    const/high16 v2, 0x900000

    new-array v2, v2, [I

    move v5, v4

    :goto_3
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->entries:[[I

    aget-object v6, v6, v4

    array-length v6, v6

    const/16 v7, 0x1000

    if-ge v5, v6, :cond_5

    div-int/lit16 v6, v5, 0x200

    mul-int/2addr v6, v3

    mul-int/2addr v6, v7

    rem-int/lit16 v8, v5, 0x200

    mul-int/2addr v8, v3

    add-int/2addr v6, v8

    invoke-virtual {v0, v5, v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->cell(I[III)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_5
    const/16 v3, 0x900

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v7, v3, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->renderedPhase:I

    goto :goto_1

    .line 85
    :goto_4
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField$Data;->bitmap:Landroid/graphics/Bitmap;

    move-object/from16 v3, p2

    invoke-direct {v1, v3, v2, v4, v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;Landroid/graphics/Bitmap;II)V

    return-object v1

    .line 79
    :cond_6
    :goto_5
    const/4 v1, 0x0

    return-object v1
.end method
