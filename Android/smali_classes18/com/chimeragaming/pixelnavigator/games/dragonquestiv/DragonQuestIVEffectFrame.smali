.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;
.super Ljava/lang/Object;
.source "DragonQuestIVEffectFrame.java"


# instance fields
.field public final flags:I

.field public final frameTable:J

.field public final header:J

.field public final inset:I

.field public final instance:I

.field public final phase:I

.field public final rotation:I

.field public final sequence:J

.field public final viewMatrix:[F


# direct methods
.method private constructor <init>(IIIIIJJJ[F)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->rotation:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->instance:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->phase:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->flags:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->inset:I

    iput-wide p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->header:J

    iput-wide p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->sequence:J

    iput-wide p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->frameTable:J

    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->viewMatrix:[F

    return-void
.end method

.method public static composeView([F[I)[I
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    if-eqz p0, :cond_4

    array-length v0, p0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_4

    if-eqz p1, :cond_4

    array-length v0, p1

    const/16 v1, 0x9

    if-ne v0, v1, :cond_4

    new-array v0, v1, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_3

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_2

    const-wide/16 v5, 0x0

    move v7, v1

    :goto_2
    if-ge v7, v3, :cond_1

    mul-int/lit8 v8, v7, 0x4

    add-int/2addr v8, v2

    aget v8, p0, v8

    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    cmpl-float v9, v9, v10

    if-gtz v9, :cond_0

    const/high16 v9, 0x45800000    # 4096.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    int-to-long v8, v8

    mul-int/lit8 v10, v7, 0x3

    add-int/2addr v10, v4

    aget v10, p1, v10

    int-to-long v10, v10

    mul-long/2addr v8, v10

    add-long/2addr v5, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native effect fixed matrix"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    mul-int/lit8 v7, v2, 0x3

    add-int/2addr v7, v4

    const/16 v8, 0xc

    shr-long/2addr v5, v8

    const-wide/16 v8, 0x7fff

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const-wide/16 v8, -0x8000

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    aput v5, v0, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native effect matrix bounds"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static decode([BI)Ljava/util/List;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    move-object/from16 v0, p0

    move/from16 v1, p1

    if-ltz v1, :cond_9

    const/16 v2, 0x800

    if-gt v1, v2, :cond_9

    if-eqz v0, :cond_9

    array-length v2, v0

    mul-int/lit8 v3, v1, 0x6c

    if-ne v2, v3, :cond_9

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 12
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_8

    mul-int/lit8 v5, v4, 0x6c

    add-int/lit8 v6, v5, 0x48

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->integer([BI)I

    move-result v11

    add-int/lit8 v6, v5, 0x68

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->integer([BI)I

    move-result v6

    if-eqz v6, :cond_7

    and-int/lit8 v6, v11, 0x1

    if-nez v6, :cond_0

    move/from16 v20, v4

    goto/16 :goto_5

    :cond_0
    add-int/lit8 v6, v5, 0x4c

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v8

    add-int/lit8 v6, v5, 0x54

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->word([BI)J

    move-result-wide v13

    add-int/lit8 v6, v5, 0x58

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->word([BI)J

    move-result-wide v9

    add-int/lit8 v6, v5, 0x5c

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->word([BI)J

    move-result-wide v6

    add-int/lit8 v12, v5, 0x62

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v12

    const/16 v15, 0x8

    invoke-static {v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->pointer(JI)Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-static {v9, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->pointer(JI)Z

    move-result v15

    if-eqz v15, :cond_6

    const/16 v15, 0xc

    invoke-static {v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->pointer(JI)Z

    move-result v15

    if-eqz v15, :cond_6

    const-wide/16 v15, 0x8

    add-long v17, v13, v15

    move/from16 v20, v4

    int-to-long v3, v12

    mul-long/2addr v3, v15

    add-long v17, v17, v3

    cmp-long v3, v9, v17

    if-nez v3, :cond_6

    const/16 v3, 0x10

    new-array v3, v3, [F

    const/16 v4, 0xf

    const/high16 v15, 0x3f800000    # 1.0f

    aput v15, v3, v4

    .line 13
    const/4 v4, 0x0

    :goto_1
    const/4 v15, 0x3

    if-ge v4, v15, :cond_2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v15, :cond_1

    mul-int/lit8 v17, v1, 0x4

    add-int v17, v17, v4

    mul-int/lit8 v18, v4, 0x3

    add-int v18, v18, v1

    const/16 v16, 0x2

    mul-int/lit8 v18, v18, 0x2

    add-int v15, v5, v18

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v15

    int-to-short v15, v15

    int-to-float v15, v15

    const/high16 v18, 0x45800000    # 4096.0f

    div-float v15, v15, v18

    aput v15, v3, v17

    add-int/lit8 v1, v1, 0x1

    const/4 v15, 0x3

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, p1

    goto :goto_1

    .line 14
    :cond_2
    const/16 v16, 0x2

    const/4 v1, 0x0

    :goto_3
    const/4 v4, 0x3

    if-ge v1, v4, :cond_4

    add-int/lit8 v15, v5, 0x14

    mul-int/lit8 v17, v1, 0x4

    add-int v15, v15, v17

    invoke-static {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->integer([BI)I

    move-result v15

    move/from16 v17, v5

    int-to-long v4, v15

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/32 v21, 0x989680

    cmp-long v4, v4, v21

    if-gtz v4, :cond_3

    add-int/lit8 v4, v1, 0xc

    int-to-float v5, v15

    aput v5, v3, v4

    add-int/lit8 v1, v1, 0x1

    move/from16 v5, v17

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect translation"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 15
    :cond_4
    move/from16 v17, v5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;

    add-int/lit8 v5, v17, 0x4e

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v4

    add-int/lit8 v5, v17, 0x3c

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->integer([BI)I

    move-result v5

    move-wide/from16 v21, v6

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v23, 0x1c80

    cmp-long v5, v5, v23

    if-gez v5, :cond_5

    add-int/lit8 v5, v17, 0x44

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->integer([BI)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    cmp-long v5, v5, v23

    if-gez v5, :cond_5

    goto :goto_4

    :cond_5
    const/16 v16, 0x3

    :goto_4
    move-wide/from16 v5, v21

    move-object v7, v1

    move-wide/from16 v17, v9

    move v9, v4

    move v10, v12

    move/from16 v12, v16

    move-wide/from16 v15, v17

    move-wide/from16 v17, v5

    move-object/from16 v19, v3

    invoke-direct/range {v7 .. v19}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;-><init>(IIIIIJJJ[F)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 12
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect source identity"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    move/from16 v20, v4

    :goto_5
    add-int/lit8 v4, v20, 0x1

    move/from16 v1, p1

    goto/16 :goto_0

    .line 16
    :cond_8
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 11
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect pool bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static half([BI)I
    .locals 1

    .line 8
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static integer([BI)I
    .locals 1

    .line 8
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method static pointer(JI)Z
    .locals 4

    .line 9
    const-wide/16 v0, 0x3

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const-wide v0, 0x80010000L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    if-ltz p2, :cond_0

    const-wide v0, 0x80200000L

    int-to-long v2, p2

    sub-long/2addr v0, v2

    cmp-long p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static quad([BIIII)[I
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    if-eqz v0, :cond_5

    if-ltz v1, :cond_5

    array-length v5, v0

    add-int/lit8 v5, v5, -0xc

    if-gt v1, v5, :cond_5

    const/4 v5, 0x2

    if-eq v4, v5, :cond_0

    const/4 v5, 0x3

    if-ne v4, v5, :cond_5

    :cond_0
    const/16 v5, -0x8000

    if-lt v2, v5, :cond_5

    const/16 v6, 0x7fff

    if-gt v2, v6, :cond_5

    if-lt v3, v5, :cond_5

    if-gt v3, v6, :cond_5

    .line 30
    aget-byte v5, v0, v1

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v1, 0x1

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v1, 0x2

    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v8, v1, 0x3

    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v1, 0x4

    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v1, v1, 0x5

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 31
    const/4 v1, 0x4

    if-lt v9, v1, :cond_1

    add-int/lit8 v5, v5, 0x1

    sub-int/2addr v9, v4

    :cond_1
    move/from16 v16, v5

    if-lt v0, v1, :cond_2

    add-int/lit8 v6, v6, 0x1

    sub-int/2addr v0, v4

    :cond_2
    move/from16 v17, v6

    add-int v1, v16, v9

    const/16 v4, 0x100

    if-lt v1, v4, :cond_3

    add-int/lit8 v9, v9, -0x1

    :cond_3
    add-int v1, v17, v0

    if-lt v1, v4, :cond_4

    add-int/lit8 v0, v0, -0x1

    :cond_4
    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->units(I)I

    move-result v14

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->units(I)I

    move-result v15

    div-int/lit8 v1, v14, 0x2

    neg-int v10, v1

    div-int/lit8 v1, v15, 0x2

    neg-int v11, v1

    add-int/2addr v7, v2

    add-int/lit8 v7, v7, -0x80

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->units(I)I

    move-result v1

    sub-int v12, v1, v10

    add-int/2addr v8, v3

    add-int/lit8 v8, v8, -0x80

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->units(I)I

    move-result v1

    sub-int v13, v1, v11

    add-int v18, v16, v9

    add-int v19, v17, v0

    filled-new-array/range {v10 .. v19}, [I

    move-result-object v0

    return-object v0

    .line 29
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native effect quad bounds"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static rotationScale([BI[B)[I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    if-eqz p0, :cond_1

    if-ltz p1, :cond_1

    array-length v0, p0

    add-int/lit8 v0, v0, -0xc

    if-gt p1, v0, :cond_1

    if-eqz p2, :cond_1

    array-length v0, p2

    const/16 v1, 0x4000

    if-ne v0, v1, :cond_1

    add-int/lit8 v0, p1, 0x6

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0xfff

    const/4 v1, 0x4

    mul-int/2addr v0, v1

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v2

    int-to-short v2, v2

    const/4 v3, 0x2

    add-int/2addr v0, v3

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result p2

    int-to-short p2, p2

    const/16 v0, 0x9

    new-array v4, v0, [I

    const/4 v5, 0x0

    aput p2, v4, v5

    neg-int v6, v2

    const/4 v7, 0x1

    aput v6, v4, v7

    aput v5, v4, v3

    const/4 v3, 0x3

    aput v2, v4, v3

    aput p2, v4, v1

    const/4 p2, 0x5

    aput v5, v4, p2

    const/4 p2, 0x6

    aput v5, v4, p2

    const/4 p2, 0x7

    aput v5, v4, p2

    const/16 p2, 0x1000

    const/16 v1, 0x8

    aput p2, v4, v1

    add-int/lit8 p2, p1, 0x8

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result p2

    int-to-short p2, p2

    add-int/lit8 p1, p1, 0xa

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result p0

    int-to-short p0, p0

    filled-new-array {p2, p0, v5}, [I

    move-result-object p0

    :goto_0
    if-ge v5, v0, :cond_0

    aget p1, v4, v5

    rem-int/lit8 p2, v5, 0x3

    aget p2, p0, p2

    mul-int/2addr p1, p2

    shr-int/lit8 p1, p1, 0xc

    int-to-short p1, p1

    aput p1, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    return-object v4

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native effect rotation bounds"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static units(I)I
    .locals 1

    .line 27
    mul-int/lit8 p0, p0, 0x7d

    div-int/lit8 v0, p0, 0xa

    and-int/lit8 p0, p0, 0x1

    add-int/2addr v0, p0

    return v0
.end method

.method static word([BI)J
    .locals 2

    .line 8
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public vertices([BIIII[B)[F
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->quad([BIIII)[I

    move-result-object v1

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p6

    invoke-static {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->rotationScale([BI[B)[I

    move-result-object v2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->viewMatrix:[F

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->composeView([F[I)[I

    move-result-object v2

    const/4 v3, 0x3

    new-array v4, v3, [I

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/16 v7, 0xc

    if-ge v6, v3, :cond_0

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->viewMatrix:[F

    aget v8, v8, v6

    const/high16 v9, 0x45800000    # 4096.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    int-to-long v10, v8

    const/4 v8, 0x2

    aget v8, v1, v8

    int-to-long v12, v8

    mul-long/2addr v10, v12

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->viewMatrix:[F

    add-int/lit8 v12, v6, 0x4

    aget v8, v8, v12

    mul-float/2addr v8, v9

    float-to-int v8, v8

    int-to-long v8, v8

    aget v12, v1, v3

    int-to-long v12, v12

    mul-long/2addr v8, v12

    add-long/2addr v10, v8

    shr-long v7, v10, v7

    long-to-int v7, v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->viewMatrix:[F

    add-int/lit8 v9, v6, 0xc

    aget v8, v8, v9

    float-to-int v8, v8

    add-int/2addr v7, v8

    aput v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    new-array v6, v7, [F

    move v8, v5

    :goto_1
    const/4 v9, 0x4

    if-ge v8, v9, :cond_4

    aget v10, v1, v5

    and-int/lit8 v11, v8, 0x1

    if-eqz v11, :cond_1

    aget v9, v1, v9

    goto :goto_2

    :cond_1
    move v9, v5

    :goto_2
    add-int/2addr v10, v9

    const/4 v9, 0x1

    aget v11, v1, v9

    and-int/lit8 v12, v8, 0x2

    if-eqz v12, :cond_2

    const/4 v12, 0x5

    aget v12, v1, v12

    goto :goto_3

    :cond_2
    move v12, v5

    :goto_3
    add-int/2addr v11, v12

    move v12, v5

    :goto_4
    if-ge v12, v3, :cond_3

    mul-int/lit8 v13, v8, 0x3

    add-int/2addr v13, v12

    aget v14, v4, v12

    int-to-long v14, v14

    mul-int/lit8 v16, v12, 0x3

    aget v3, v2, v16

    move-object/from16 p3, v6

    int-to-long v5, v3

    move v3, v8

    int-to-long v7, v10

    mul-long/2addr v5, v7

    add-int/lit8 v16, v16, 0x1

    aget v7, v2, v16

    int-to-long v7, v7

    move/from16 p5, v10

    int-to-long v9, v11

    mul-long/2addr v7, v9

    add-long/2addr v5, v7

    const/16 v7, 0xc

    shr-long/2addr v5, v7

    add-long/2addr v14, v5

    long-to-float v5, v14

    aput v5, p3, v13

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v6, p3

    move/from16 v10, p5

    move v8, v3

    const/4 v3, 0x3

    const/4 v5, 0x0

    const/4 v9, 0x1

    goto :goto_4

    :cond_3
    move-object/from16 p3, v6

    move v3, v8

    add-int/lit8 v8, v3, 0x1

    const/4 v3, 0x3

    const/4 v5, 0x0

    goto :goto_1

    :cond_4
    move-object/from16 p3, v6

    return-object p3
.end method
