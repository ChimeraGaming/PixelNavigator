.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;
.super Ljava/lang/Object;
.source "DragonQuestVCurves.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 48
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static read([BII)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;
    .locals 21

    .line 56
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    if-eqz v0, :cond_9

    if-ltz v1, :cond_9

    if-ltz v2, :cond_9

    array-length v3, v0

    if-gt v2, v3, :cond_9

    add-int/lit8 v3, v2, -0x4

    if-gt v1, v3, :cond_9

    .line 58
    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->half([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x2

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->half([BI)I

    move-result v6

    .line 59
    const/4 v4, 0x1

    const/4 v5, 0x4

    if-ne v6, v5, :cond_1

    .line 60
    if-ne v3, v4, :cond_0

    add-int/lit8 v2, v2, -0x8

    if-gt v1, v2, :cond_0

    .line 62
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    add-int/2addr v1, v5

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->word([BI)I

    move-result v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v7, 0x8

    const-wide/16 v8, 0x0

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v5, v2

    invoke-direct/range {v5 .. v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;-><init>(IIJZI[J[I[ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$1;)V

    return-object v2

    .line 61
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Constant curve bounds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 64
    :cond_1
    if-ltz v6, :cond_8

    const/4 v7, 0x2

    if-gt v6, v7, :cond_8

    if-eqz v3, :cond_8

    .line 66
    shl-int/2addr v7, v6

    .line 67
    int-to-long v8, v7

    int-to-long v10, v3

    mul-long/2addr v8, v10

    const-wide/16 v10, 0x4

    add-long/2addr v8, v10

    .line 68
    int-to-long v10, v1

    add-long/2addr v10, v8

    int-to-long v12, v2

    cmp-long v2, v10, v12

    if-gtz v2, :cond_7

    .line 70
    new-array v12, v3, [J

    .line 71
    new-array v13, v3, [I

    new-array v14, v3, [I

    .line 72
    nop

    .line 73
    nop

    .line 74
    const/4 v2, 0x0

    const-wide/16 v10, 0x0

    move v15, v2

    :goto_0
    if-ge v2, v3, :cond_6

    .line 75
    add-int/lit8 v16, v1, 0x4

    mul-int v17, v7, v2

    add-int v5, v16, v17

    .line 76
    if-nez v6, :cond_2

    aget-byte v4, v0, v5

    and-int/lit16 v4, v4, 0xff

    goto :goto_1

    :cond_2
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->half([BI)I

    move-result v4

    .line 77
    :goto_1
    if-nez v6, :cond_3

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, v0, v5

    const/4 v1, 0x1

    goto :goto_2

    .line 78
    :cond_3
    const/4 v1, 0x1

    if-ne v6, v1, :cond_4

    add-int/lit8 v5, v5, 0x2

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->half([BI)I

    move-result v5

    int-to-short v5, v5

    goto :goto_2

    :cond_4
    add-int/lit8 v5, v5, 0x4

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->word([BI)I

    move-result v5

    .line 79
    :goto_2
    if-eqz v4, :cond_5

    .line 80
    aput-wide v10, v12, v2

    .line 81
    aput v15, v13, v2

    .line 82
    aput v5, v14, v2

    .line 83
    move/from16 v16, v2

    int-to-long v1, v4

    add-long/2addr v10, v1

    .line 84
    move/from16 v18, v3

    int-to-long v3, v15

    move-wide/from16 v19, v10

    int-to-long v10, v5

    mul-long/2addr v10, v1

    add-long/2addr v3, v10

    long-to-int v15, v3

    .line 74
    add-int/lit8 v2, v16, 0x1

    move/from16 v1, p1

    move/from16 v3, v18

    move-wide/from16 v10, v19

    const/4 v4, 0x1

    const/4 v5, 0x4

    goto :goto_0

    .line 79
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Zero-length curve run"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 86
    :cond_6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;

    long-to-int v7, v8

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v5, v0

    move-wide v8, v10

    move v10, v1

    move v11, v15

    move-object v15, v2

    invoke-direct/range {v5 .. v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;-><init>(IIJZI[J[I[ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$1;)V

    return-object v0

    .line 69
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Curve block bounds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported curve encoding"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Curve header bounds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static word([BI)I
    .locals 1

    .line 52
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method
